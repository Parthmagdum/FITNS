package com.trakvrs.fitns

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.DashPathEffect
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioManager
import android.media.ToneGenerator
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.SeekBar
import android.widget.TextView
import androidx.activity.ComponentActivity
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageCapture
import androidx.camera.core.ImageCaptureException
import androidx.camera.core.Preview
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.core.content.ContextCompat
import java.io.File

/**
 * The camera for progress photos, made for doing it the same way every
 * time: the last photo of this pose shows faintly over the camera (the
 * "ghost") so you stand where you stood, an outline of the pose shows
 * where there's no ghost yet, and a self-timer lets the phone sit on a
 * shelf while you step back. Front, side and back, one after another.
 *
 * Extras in: [POSE] (front/side/back), [GHOST] (a file path, or none),
 * [STEP] like "1 of 3". Out: [RESULT_PATH], the photo in the app's cache;
 * MainActivity saves it like any other.
 */
class PoseCameraActivity : ComponentActivity() {
    private lateinit var preview: PreviewView
    private lateinit var ghost: ImageView
    private lateinit var outline: PoseOutline
    private lateinit var countdown: TextView
    private lateinit var timerButton: TextView
    private lateinit var flipButton: TextView
    private lateinit var shutter: View

    private var capture: ImageCapture? = null
    private var front = false
    private var timer = 10
    private var busy = false
    private val main = Handler(Looper.getMainLooper())
    private val beeper by lazy { ToneGenerator(AudioManager.STREAM_MUSIC, 80) }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        val prefs = getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        front = prefs.getBoolean("front", false)
        timer = prefs.getInt("timer", 10)
        setContentView(layout(prefs.getInt("ghost", 40)))
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.CAMERA) ==
            PackageManager.PERMISSION_GRANTED
        ) {
            startCamera()
        } else {
            requestPermissions(arrayOf(Manifest.permission.CAMERA), CAMERA_PERMISSION)
        }
    }

    override fun onRequestPermissionsResult(code: Int, permissions: Array<String>, results: IntArray) {
        super.onRequestPermissionsResult(code, permissions, results)
        if (code != CAMERA_PERMISSION) return
        if (results.firstOrNull() == PackageManager.PERMISSION_GRANTED) {
            startCamera()
        } else {
            setResult(RESULT_CANCELED)
            finish()
        }
    }

    private fun dp(v: Float) = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, resources.displayMetrics)
    private fun dpi(v: Int) = dp(v.toFloat()).toInt()

    private fun pill(text: String, onTap: () -> Unit) = TextView(this).apply {
        this.text = text
        setTextColor(Color.WHITE)
        textSize = 14f
        typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
        gravity = Gravity.CENTER
        setPadding(dpi(16), dpi(10), dpi(16), dpi(10))
        background = GradientDrawable().apply {
            cornerRadius = dp(24f)
            setColor(0x66000000)
        }
        setOnClickListener { onTap() }
    }

    private fun layout(ghostAlpha: Int): View {
        val pose = intent.getStringExtra(POSE) ?: "front"
        val root = FrameLayout(this).apply { setBackgroundColor(Color.BLACK) }
        preview = PreviewView(this).apply {
            scaleType = PreviewView.ScaleType.FILL_CENTER
            implementationMode = PreviewView.ImplementationMode.COMPATIBLE
        }
        root.addView(preview, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // The last photo of this pose, faint, filling the frame the same way
        // the camera does — so lining up with it is lining up the photo.
        ghost = ImageView(this).apply {
            scaleType = ImageView.ScaleType.CENTER_CROP
            alpha = ghostAlpha / 100f
        }
        val ghostPath = intent.getStringExtra(GHOST)
        val ghostBitmap = ghostPath?.let { path ->
            if (File(path).exists()) {
                BitmapFactory.decodeFile(path, BitmapFactory.Options().apply { inSampleSize = 2 })
            } else {
                null
            }
        }
        if (ghostBitmap != null) ghost.setImageBitmap(ghostBitmap)
        root.addView(ghost, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        outline = PoseOutline(this, pose, showBody = ghostBitmap == null)
        root.addView(outline, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // Top: which pose, and what to do.
        val top = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(dpi(20), dpi(40), dpi(20), dpi(12))
            background = GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                intArrayOf(0xAA000000.toInt(), 0x00000000),
            )
        }
        top.addView(TextView(this).apply {
            text = listOfNotNull(
                intent.getStringExtra(STEP),
                pose.replaceFirstChar { it.uppercase() },
            ).joinToString(" · ")
            setTextColor(Color.WHITE)
            textSize = 22f
            typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
            gravity = Gravity.CENTER
        })
        top.addView(TextView(this).apply {
            text = when {
                ghostBitmap != null -> "Stand where the faint photo stands — head and feet on the same lines."
                pose == "side" -> "Turn sideways, arms relaxed. Head on the top line, feet on the bottom one."
                pose == "back" -> "Back to the camera, arms a little out. Head and feet on the lines."
                else -> "Face the camera, arms a little out, relaxed. Head and feet on the lines."
            }
            setTextColor(0xDDFFFFFF.toInt())
            textSize = 14f
            gravity = Gravity.CENTER
            setPadding(0, dpi(6), 0, 0)
        })
        root.addView(top, FrameLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, Gravity.TOP))

        countdown = TextView(this).apply {
            setTextColor(Color.WHITE)
            textSize = 120f
            typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
            gravity = Gravity.CENTER
            setShadowLayer(dp(12f), 0f, 0f, Color.BLACK)
            visibility = View.GONE
        }
        root.addView(countdown, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // Bottom: ghost strength, timer, shutter, flip.
        val bottom = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dpi(20), dpi(16), dpi(20), dpi(36))
            background = GradientDrawable(
                GradientDrawable.Orientation.BOTTOM_TOP,
                intArrayOf(0xCC000000.toInt(), 0x00000000),
            )
        }
        if (ghostBitmap != null) {
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
            }
            row.addView(TextView(this).apply {
                text = "Ghost"
                setTextColor(Color.WHITE)
                textSize = 13f
            })
            row.addView(
                SeekBar(this).apply {
                    max = 80
                    progress = ghostAlpha
                    setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
                        override fun onProgressChanged(s: SeekBar?, value: Int, fromUser: Boolean) {
                            ghost.alpha = value / 100f
                            getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("ghost", value).apply()
                        }

                        override fun onStartTrackingTouch(s: SeekBar?) {}
                        override fun onStopTrackingTouch(s: SeekBar?) {}
                    })
                },
                LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f),
            )
            bottom.addView(row)
        }
        val controls = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dpi(14), 0, 0)
        }
        timerButton = pill(timerLabel()) {
            timer = when (timer) { 0 -> 3; 3 -> 10; else -> 0 }
            timerButton.text = timerLabel()
            getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("timer", timer).apply()
        }
        controls.addView(timerButton, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        shutter = View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.WHITE)
                setStroke(dpi(5), 0xFFEA580C.toInt())
            }
            contentDescription = "Take photo"
            setOnClickListener { shoot() }
        }
        controls.addView(shutter, LinearLayout.LayoutParams(dpi(76), dpi(76)).apply {
            leftMargin = dpi(16)
            rightMargin = dpi(16)
        })
        flipButton = pill(if (front) "Selfie cam" else "Back cam") {
            front = !front
            flipButton.text = if (front) "Selfie cam" else "Back cam"
            getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean("front", front).apply()
            startCamera()
        }
        controls.addView(flipButton, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        bottom.addView(controls)
        bottom.addView(pill("Skip") {
            setResult(RESULT_CANCELED, Intent().putExtra(SKIPPED, true))
            finish()
        }.apply { background = null; textSize = 13f })
        root.addView(bottom, FrameLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, Gravity.BOTTOM))
        return root
    }

    private fun timerLabel() = if (timer == 0) "Timer off" else "Timer ${timer}s"

    private fun startCamera() {
        val future = ProcessCameraProvider.getInstance(this)
        future.addListener({
            val provider = try {
                future.get()
            } catch (e: Exception) {
                setResult(RESULT_CANCELED)
                finish()
                return@addListener
            }
            val selector = if (front) CameraSelector.DEFAULT_FRONT_CAMERA else CameraSelector.DEFAULT_BACK_CAMERA
            val use = Preview.Builder().build().also { it.surfaceProvider = preview.surfaceProvider }
            val shot = ImageCapture.Builder()
                .setCaptureMode(ImageCapture.CAPTURE_MODE_MAXIMIZE_QUALITY)
                .build()
            try {
                provider.unbindAll()
                provider.bindToLifecycle(this, selector, use, shot)
                capture = shot
            } catch (e: Exception) {
                // No such camera: go back to the other one.
                if (front) {
                    front = false
                    flipButton.text = "Back cam"
                    startCamera()
                } else {
                    setResult(RESULT_CANCELED)
                    finish()
                }
            }
        }, ContextCompat.getMainExecutor(this))
    }

    private fun shoot() {
        if (busy) return
        busy = true
        shutter.alpha = 0.5f
        if (timer == 0) return take()
        var left = timer
        countdown.visibility = View.VISIBLE
        val tick = object : Runnable {
            override fun run() {
                if (left == 0) {
                    countdown.visibility = View.GONE
                    take()
                    return
                }
                countdown.text = "$left"
                beeper.startTone(if (left <= 3) ToneGenerator.TONE_PROP_BEEP2 else ToneGenerator.TONE_PROP_BEEP, 120)
                left--
                main.postDelayed(this, 1000)
            }
        }
        main.post(tick)
    }

    private fun take() {
        val shot = capture ?: run { busy = false; shutter.alpha = 1f; return }
        val file = File(cacheDir, "pose_${System.currentTimeMillis()}.jpg")
        val metadata = ImageCapture.Metadata().apply { isReversedHorizontal = front }
        val options = ImageCapture.OutputFileOptions.Builder(file).setMetadata(metadata).build()
        shot.takePicture(options, ContextCompat.getMainExecutor(this), object : ImageCapture.OnImageSavedCallback {
            override fun onImageSaved(output: ImageCapture.OutputFileResults) {
                beeper.startTone(ToneGenerator.TONE_PROP_ACK, 150)
                setResult(RESULT_OK, Intent().putExtra(RESULT_PATH, file.absolutePath))
                finish()
            }

            override fun onError(e: ImageCaptureException) {
                busy = false
                shutter.alpha = 1f
            }
        })
    }

    override fun onDestroy() {
        main.removeCallbacksAndMessages(null)
        beeper.release()
        super.onDestroy()
    }

    companion object {
        const val POSE = "pose"
        const val GHOST = "ghost"
        const val STEP = "step"
        const val RESULT_PATH = "path"
        const val SKIPPED = "skipped"
        private const val PREFS = "fitns_pose_camera"
        private const val CAMERA_PERMISSION = 4201
    }
}

/**
 * The guide over the camera: a centre line, the lines head and feet go on,
 * and — before there's a photo to follow — an outline of the pose.
 */
class PoseOutline(context: Context, private val pose: String, private val showBody: Boolean) : View(context) {
    private val line = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = 0x99FFFFFF.toInt()
        strokeWidth = 3f
        style = Paint.Style.STROKE
        pathEffect = DashPathEffect(floatArrayOf(18f, 14f), 0f)
    }
    private val body = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = 0xCCEA580C.toInt()
        strokeWidth = 6f
        style = Paint.Style.STROKE
        strokeJoin = Paint.Join.ROUND
        strokeCap = Paint.Cap.ROUND
    }

    override fun onDraw(canvas: Canvas) {
        val w = width.toFloat()
        val h = height.toFloat()
        val head = h * 0.16f
        val feet = h * 0.86f
        canvas.drawLine(w / 2, head - 40, w / 2, feet + 40, line)
        canvas.drawLine(w * 0.12f, head, w * 0.88f, head, line)
        canvas.drawLine(w * 0.12f, feet, w * 0.88f, feet, line)
        if (!showBody) return
        val tall = feet - head
        val cx = w / 2
        val u = tall / 8 // a head's height
        val path = Path()
        if (pose == "side") {
            canvas.drawOval(RectF(cx - u * 0.42f, head, cx + u * 0.42f, head + u), body)
            path.moveTo(cx - u * 0.15f, head + u)
            path.lineTo(cx - u * 0.2f, head + u * 1.25f)
            path.cubicTo(cx - u * 0.7f, head + u * 1.6f, cx - u * 0.6f, head + u * 3.2f, cx - u * 0.45f, head + u * 4.1f)
            path.lineTo(cx - u * 0.35f, feet)
            path.moveTo(cx + u * 0.15f, head + u)
            path.lineTo(cx + u * 0.25f, head + u * 1.3f)
            path.cubicTo(cx + u * 0.75f, head + u * 1.9f, cx + u * 0.7f, head + u * 3.4f, cx + u * 0.45f, head + u * 4.1f)
            path.lineTo(cx + u * 0.4f, feet - u * 0.2f)
            path.lineTo(cx + u * 0.9f, feet)
            // The arm, hanging down the side.
            path.moveTo(cx, head + u * 1.6f)
            path.lineTo(cx + u * 0.1f, head + u * 3.9f)
        } else {
            canvas.drawOval(RectF(cx - u * 0.38f, head, cx + u * 0.38f, head + u), body)
            val shoulder = u * 1.05f
            path.moveTo(cx - u * 0.18f, head + u)
            path.lineTo(cx - u * 0.2f, head + u * 1.2f)
            path.lineTo(cx - shoulder, head + u * 1.45f)
            path.lineTo(cx - shoulder * 1.35f, head + u * 3.9f)
            path.moveTo(cx - shoulder * 0.9f, head + u * 1.6f)
            path.cubicTo(cx - u * 0.75f, head + u * 2.6f, cx - u * 0.7f, head + u * 3.2f, cx - u * 0.8f, head + u * 4f)
            path.lineTo(cx - u * 0.5f, feet)
            path.lineTo(cx - u * 0.1f, feet)
            path.lineTo(cx, head + u * 4.4f)
            path.lineTo(cx + u * 0.1f, feet)
            path.lineTo(cx + u * 0.5f, feet)
            path.lineTo(cx + u * 0.8f, head + u * 4f)
            path.cubicTo(cx + u * 0.7f, head + u * 3.2f, cx + u * 0.75f, head + u * 2.6f, cx + shoulder * 0.9f, head + u * 1.6f)
            path.moveTo(cx + u * 0.18f, head + u)
            path.lineTo(cx + u * 0.2f, head + u * 1.2f)
            path.lineTo(cx + shoulder, head + u * 1.45f)
            path.lineTo(cx + shoulder * 1.35f, head + u * 3.9f)
        }
        canvas.drawPath(path, body)
    }
}
