package com.trakvrs.fitns

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.le.ScanCallback
import android.bluetooth.le.ScanFilter
import android.bluetooth.le.ScanResult
import android.bluetooth.le.ScanSettings
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.ParcelUuid
import java.util.UUID

/**
 * A Bluetooth heart-rate strap (or watch) that speaks the standard Heart
 * Rate profile: chest straps from Polar, Garmin, Wahoo, Decathlon, Coospo…
 * Readings are kept in memory with their times, so a workout or ride asks
 * afterwards for its own average and peak. Smart scales aren't here: most
 * speak their maker's own protocol, not a standard one.
 */
@SuppressLint("MissingPermission")
object HeartRate {
    private val SERVICE: UUID = UUID.fromString("0000180d-0000-1000-8000-00805f9b34fb")
    private val MEASUREMENT: UUID = UUID.fromString("00002a37-0000-1000-8000-00805f9b34fb")
    private val CONFIG: UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb")
    private const val PREFS = "fitns_hr"

    private val main = Handler(Looper.getMainLooper())
    private var gatt: BluetoothGatt? = null
    private var scanCallback: ScanCallback? = null

    /** Told of each reading and connection change: bpm, connected, name. */
    var onChange: ((Map<String, Any?>) -> Unit)? = null

    /** Told of each strap a scan finds: address, name, rssi. */
    var onFound: ((Map<String, Any?>) -> Unit)? = null

    @Volatile var bpm: Int? = null
        private set
    @Volatile var connected = false
        private set
    var name: String? = null
        private set

    /** (time ms, bpm), oldest first; the last 12 hours. */
    private val samples = ArrayDeque<Pair<Long, Int>>()

    fun permissions(): Array<String> =
        if (Build.VERSION.SDK_INT >= 31) {
            arrayOf(Manifest.permission.BLUETOOTH_SCAN, Manifest.permission.BLUETOOTH_CONNECT)
        } else {
            arrayOf(Manifest.permission.ACCESS_FINE_LOCATION)
        }

    fun allowed(context: Context) = permissions().all {
        context.checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED
    }

    private fun adapter(context: Context) =
        (context.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager)?.adapter

    fun available(context: Context) = adapter(context) != null &&
        context.packageManager.hasSystemFeature(PackageManager.FEATURE_BLUETOOTH_LE)

    fun enabled(context: Context) = adapter(context)?.isEnabled == true

    /** Looks for straps for [seconds]; each found goes to [onFound]. */
    fun scan(context: Context, seconds: Int = 15): Boolean {
        if (!allowed(context)) return false
        val scanner = adapter(context)?.bluetoothLeScanner ?: return false
        stopScan(context)
        val seen = mutableSetOf<String>()
        val callback = object : ScanCallback() {
            override fun onScanResult(type: Int, result: ScanResult) {
                val d = result.device
                if (!seen.add(d.address)) return
                val n = result.scanRecord?.deviceName ?: d.name
                main.post {
                    onFound?.invoke(mapOf("address" to d.address, "name" to (n ?: "Heart-rate strap"), "rssi" to result.rssi))
                }
            }
        }
        scanCallback = callback
        scanner.startScan(
            listOf(ScanFilter.Builder().setServiceUuid(ParcelUuid(SERVICE)).build()),
            ScanSettings.Builder().setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY).build(),
            callback,
        )
        main.postDelayed({ stopScan(context) }, seconds * 1000L)
        return true
    }

    fun stopScan(context: Context) {
        val callback = scanCallback ?: return
        scanCallback = null
        if (!allowed(context)) return
        try {
            adapter(context)?.bluetoothLeScanner?.stopScan(callback)
        } catch (_: Exception) {
        }
    }

    /** Connects to [address] and keeps reconnecting whenever it's in reach. */
    fun connect(context: Context, address: String, label: String?) {
        if (!allowed(context)) return
        val app = context.applicationContext
        app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putString("address", address).putString("name", label).apply()
        if (gatt?.device?.address == address) return
        disconnect()
        name = label
        val device: BluetoothDevice = adapter(app)?.getRemoteDevice(address) ?: return
        gatt = if (Build.VERSION.SDK_INT >= 23) {
            device.connectGatt(app, true, callback, BluetoothDevice.TRANSPORT_LE)
        } else {
            device.connectGatt(app, true, callback)
        }
    }

    /** The strap chosen before, if any: for a ride started outside FITNS. */
    fun connectSaved(context: Context) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val address = prefs.getString("address", null) ?: return
        if (!adapterOn(context)) return
        connect(context, address, prefs.getString("name", null))
    }

    private fun adapterOn(context: Context) = try {
        enabled(context)
    } catch (_: SecurityException) {
        false
    }

    fun disconnect() {
        try {
            gatt?.disconnect()
            gatt?.close()
        } catch (_: Exception) {
        }
        gatt = null
        connected = false
        bpm = null
        report()
    }

    /** Stops using the strap for good. */
    fun forget(context: Context) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().clear().apply()
        disconnect()
        name = null
    }

    fun state(): Map<String, Any?> = mapOf("bpm" to bpm, "connected" to connected, "name" to name)

    /** Average and peak between [from] and [to] (ms); null with too few readings. */
    @Synchronized
    fun summary(from: Long, to: Long): Map<String, Int>? {
        val inRange = samples.filter { it.first in from..to }.map { it.second }
        if (inRange.size < 3) return null
        return mapOf("avg" to inRange.average().toInt(), "max" to inRange.max(), "count" to inRange.size)
    }

    @Synchronized
    private fun keep(value: Int) {
        val now = System.currentTimeMillis()
        // About one a second is plenty; straps can send more.
        if (samples.isNotEmpty() && now - samples.last().first < 900) return
        samples.addLast(now to value)
        val cutoff = now - 12 * 3600_000L
        while (samples.isNotEmpty() && samples.first().first < cutoff) samples.removeFirst()
    }

    private fun report() = main.post { onChange?.invoke(state()) }

    private val callback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(g: BluetoothGatt, status: Int, newState: Int) {
            if (newState == BluetoothProfile.STATE_CONNECTED) {
                connected = true
                g.discoverServices()
            } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
                connected = false
                bpm = null
            }
            report()
        }

        override fun onServicesDiscovered(g: BluetoothGatt, status: Int) {
            val c = g.getService(SERVICE)?.getCharacteristic(MEASUREMENT) ?: return
            g.setCharacteristicNotification(c, true)
            val d = c.getDescriptor(CONFIG) ?: return
            if (Build.VERSION.SDK_INT >= 33) {
                g.writeDescriptor(d, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE)
            } else {
                @Suppress("DEPRECATION")
                d.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                @Suppress("DEPRECATION")
                g.writeDescriptor(d)
            }
        }

        override fun onCharacteristicChanged(g: BluetoothGatt, c: BluetoothGattCharacteristic, value: ByteArray) {
            read(value)
        }

        @Deprecated("Before Android 13")
        override fun onCharacteristicChanged(g: BluetoothGatt, c: BluetoothGattCharacteristic) {
            @Suppress("DEPRECATION")
            c.value?.let { read(it) }
        }
    }

    private fun read(value: ByteArray) {
        val v = parse(value) ?: return
        if (v !in 25..250) return
        bpm = v
        keep(v)
        report()
    }

    /** The Heart Rate Measurement value: flag bit 0 says 8 or 16 bits. */
    fun parse(value: ByteArray): Int? {
        if (value.isEmpty()) return null
        val wide = value[0].toInt() and 1 == 1
        return if (wide) {
            if (value.size < 3) null
            else (value[1].toInt() and 0xff) or ((value[2].toInt() and 0xff) shl 8)
        } else {
            if (value.size < 2) null else value[1].toInt() and 0xff
        }
    }
}
