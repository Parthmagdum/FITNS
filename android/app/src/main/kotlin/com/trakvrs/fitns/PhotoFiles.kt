package com.trakvrs.fitns

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Matrix
import android.media.ExifInterface
import android.net.Uri
import android.provider.MediaStore
import java.io.File
import java.text.SimpleDateFormat
import java.util.Locale

/**
 * Progress photos, kept in FITNS's private storage: only this app can see
 * them, and they go when the app is uninstalled. Each picked or taken image
 * is shrunk to at most [MAX_SIDE] px on its long side (a phone photo can be
 * 12 MP; a year of weekly ones would fill a phone) and turned upright from
 * its EXIF orientation, which decoding would otherwise lose.
 */
object PhotoFiles {
    private const val DIR = "progress_photos"
    private const val MAX_SIDE = 2048

    /**
     * When the photo at [uri] was taken (millis), from its EXIF capture time
     * or else the gallery's record; null if neither says.
     */
    fun takenAt(context: Context, uri: Uri): Long? {
        val resolver = context.contentResolver
        try {
            resolver.openInputStream(uri)?.use { stream ->
                val exif = ExifInterface(stream)
                val text = exif.getAttribute(ExifInterface.TAG_DATETIME_ORIGINAL)
                    ?: exif.getAttribute(ExifInterface.TAG_DATETIME)
                if (text != null) {
                    val parsed = SimpleDateFormat("yyyy:MM:dd HH:mm:ss", Locale.US).parse(text)
                    if (parsed != null && plausible(parsed.time)) return parsed.time
                }
            }
        } catch (e: Exception) {
            // No readable EXIF: try the gallery.
        }
        try {
            resolver.query(uri, arrayOf(MediaStore.Images.ImageColumns.DATE_TAKEN), null, null, null)?.use {
                if (it.moveToFirst() && !it.isNull(0)) {
                    val millis = it.getLong(0)
                    if (plausible(millis)) return millis
                }
            }
        } catch (e: Exception) {
            // Not a gallery item (a file manager's), or no such column.
        }
        return null
    }

    /** After 2000 and not in the future. */
    private fun plausible(millis: Long): Boolean =
        millis > 946_684_800_000L && millis <= System.currentTimeMillis() + 86_400_000L

    /** Copies [uri] into private storage as a JPEG; returns its path. */
    fun save(context: Context, uri: Uri): String {
        val resolver = context.contentResolver
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        resolver.openInputStream(uri)!!.use { BitmapFactory.decodeStream(it, null, bounds) }
        var sample = 1
        while (maxOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= MAX_SIDE) sample *= 2
        val decoded = resolver.openInputStream(uri)!!.use {
            BitmapFactory.decodeStream(it, null, BitmapFactory.Options().apply { inSampleSize = sample })
        } ?: throw IllegalStateException("Not an image")

        // Turned, and mirrored too for a selfie taken the way it looked.
        val (rotation, mirror) = try {
            resolver.openInputStream(uri)!!.use {
                when (ExifInterface(it).getAttributeInt(ExifInterface.TAG_ORIENTATION, ExifInterface.ORIENTATION_NORMAL)) {
                    ExifInterface.ORIENTATION_ROTATE_90 -> 90f to false
                    ExifInterface.ORIENTATION_ROTATE_180 -> 180f to false
                    ExifInterface.ORIENTATION_ROTATE_270 -> 270f to false
                    ExifInterface.ORIENTATION_FLIP_HORIZONTAL -> 0f to true
                    ExifInterface.ORIENTATION_FLIP_VERTICAL -> 180f to true
                    ExifInterface.ORIENTATION_TRANSPOSE -> 90f to true
                    ExifInterface.ORIENTATION_TRANSVERSE -> 270f to true
                    else -> 0f to false
                }
            }
        } catch (e: Exception) {
            0f to false
        }
        val scale = minOf(1f, MAX_SIDE.toFloat() / maxOf(decoded.width, decoded.height))
        val matrix = Matrix().apply {
            postScale(if (mirror) -scale else scale, scale)
            postRotate(rotation)
        }
        val upright = Bitmap.createBitmap(decoded, 0, 0, decoded.width, decoded.height, matrix, true)

        val dir = File(context.filesDir, DIR).apply { mkdirs() }
        val file = File(dir, "${System.currentTimeMillis()}.jpg")
        file.outputStream().use { upright.compress(Bitmap.CompressFormat.JPEG, 85, it) }
        if (upright !== decoded) upright.recycle()
        decoded.recycle()
        return file.absolutePath
    }
}
