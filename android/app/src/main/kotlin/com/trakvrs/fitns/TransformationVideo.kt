package com.trakvrs.fitns

import android.content.ContentValues
import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.media.ExifInterface
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.media.MediaMuxer
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import java.io.File

/**
 * A transformation video made on the phone, offline: the progress photos
 * of one pose in date order, each held a moment and dissolving into the
 * next with a slow zoom, the day, date and weight over each, a title card
 * first and the change at the end. Drawn with a Canvas onto the encoder's
 * own surface (Android's built-in H.264 encoder) and saved as an MP4 in
 * Movies/FITNS.
 */
object TransformationVideo {
    const val W = 1080
    const val H = 1920
    private const val FPS = 30
    private const val ACCENT = 0xFFEA580C.toInt()

    class Frame(val path: String, val top: String, val middle: String, val bottom: String)

    class Spec(
        val frames: List<Frame>,
        val title: String,
        val subtitle: String,
        val endTitle: String,
        val endSubtitle: String,
        val secondsEach: Double,
    )

    fun parse(args: Map<*, *>): Spec = Spec(
        frames = (args["frames"] as? List<*>).orEmpty().mapNotNull { f ->
            val m = f as? Map<*, *> ?: return@mapNotNull null
            val path = m["path"] as? String ?: return@mapNotNull null
            Frame(path, m["top"] as? String ?: "", m["middle"] as? String ?: "", m["bottom"] as? String ?: "")
        },
        title = args["title"] as? String ?: "",
        subtitle = args["subtitle"] as? String ?: "",
        endTitle = args["endTitle"] as? String ?: "",
        endSubtitle = args["endSubtitle"] as? String ?: "",
        secondsEach = (args["secondsEach"] as? Number)?.toDouble() ?: 0.8,
    )

    /**
     * Makes the video and saves it; returns its link (a content:// Uri on
     * Android 10+, else a file path). [progress] gets 0–1 as it goes.
     */
    fun make(context: Context, spec: Spec, progress: (Double) -> Unit): String {
        require(spec.frames.isNotEmpty()) { "no photos" }
        val out = File(context.cacheDir, "fitns_transformation.mp4")
        out.delete()
        encode(spec, out, progress)
        return publish(context, out)
    }

    private fun encode(spec: Spec, out: File, progress: (Double) -> Unit) {
        val format = MediaFormat.createVideoFormat(MediaFormat.MIMETYPE_VIDEO_AVC, W, H).apply {
            setInteger(MediaFormat.KEY_COLOR_FORMAT, MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface)
            setInteger(MediaFormat.KEY_BIT_RATE, 10_000_000)
            setInteger(MediaFormat.KEY_FRAME_RATE, FPS)
            setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 1)
        }
        val codec = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_VIDEO_AVC)
        codec.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
        val surface = codec.createInputSurface()
        codec.start()
        val muxer = MediaMuxer(out.absolutePath, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
        var track = -1
        var written = 0
        val info = MediaCodec.BufferInfo()

        fun drain(end: Boolean) {
            while (true) {
                val index = codec.dequeueOutputBuffer(info, if (end) 10_000 else 0)
                when {
                    index == MediaCodec.INFO_TRY_AGAIN_LATER -> if (!end) return
                    index == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                        track = muxer.addTrack(codec.outputFormat)
                        muxer.start()
                    }
                    index >= 0 -> {
                        val buffer = codec.getOutputBuffer(index)
                        val config = info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG != 0
                        if (buffer != null && info.size > 0 && !config && track >= 0) {
                            // Frames are drawn faster than real time: their
                            // times are set by count, not by the clock.
                            info.presentationTimeUs = written * 1_000_000L / FPS
                            buffer.position(info.offset)
                            buffer.limit(info.offset + info.size)
                            muxer.writeSampleData(track, buffer, info)
                            written++
                        }
                        codec.releaseOutputBuffer(index, false)
                        if (info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) return
                    }
                }
            }
        }

        val intro = (1.8 * FPS).toInt()
        val each = (spec.secondsEach * FPS).toInt().coerceAtLeast(6)
        val fade = (each / 2).coerceAtMost((0.4 * FPS).toInt())
        val outro = (2.6 * FPS).toInt()
        val total = intro + each * spec.frames.size + outro
        val cache = HashMap<Int, Bitmap?>()
        fun photo(i: Int): Bitmap? {
            if (i !in spec.frames.indices) return null
            return cache.getOrPut(i) {
                // Two photos are needed at once (one dissolving into the next).
                cache.keys.filter { it < i - 1 }.forEach { cache.remove(it)?.recycle() }
                load(spec.frames[i].path)
            }
        }

        val paints = Paints()
        try {
            for (f in 0 until total) {
                val canvas = if (Build.VERSION.SDK_INT >= 23) surface.lockHardwareCanvas() else surface.lockCanvas(null)
                try {
                    canvas.drawColor(Color.BLACK)
                    when {
                        f < intro -> {
                            drawPhoto(canvas, photo(0), 1f + f / intro.toFloat() * 0.03f, 0.35f, paints)
                            val a = (f / (0.5f * FPS)).coerceIn(0f, 1f)
                            titleCard(canvas, spec.title, spec.subtitle, a, paints)
                        }
                        f < intro + each * spec.frames.size -> {
                            val local = f - intro
                            val i = local / each
                            val t = local % each
                            val zoom = 1f + t / each.toFloat() * 0.04f
                            drawPhoto(canvas, photo(i), zoom, 1f, paints)
                            var labelFrom = i
                            if (t >= each - fade && i + 1 < spec.frames.size) {
                                val mix = (t - (each - fade) + 1) / fade.toFloat()
                                drawPhoto(canvas, photo(i + 1), 1f, mix, paints)
                                if (mix > 0.5f) labelFrom = i + 1
                            }
                            captions(canvas, spec.frames[labelFrom], paints)
                            timeline(canvas, (local + 1) / (each * spec.frames.size).toFloat(), paints)
                        }
                        else -> {
                            val t = f - intro - each * spec.frames.size
                            val dim = 1f - (t / (0.8f * FPS)).coerceIn(0f, 0.65f)
                            drawPhoto(canvas, photo(spec.frames.lastIndex), 1.04f, dim, paints)
                            val a = (t / (0.6f * FPS)).coerceIn(0f, 1f)
                            titleCard(canvas, spec.endTitle, spec.endSubtitle, a, paints)
                        }
                    }
                    brand(canvas, paints)
                } finally {
                    surface.unlockCanvasAndPost(canvas)
                }
                drain(false)
                if (f % 10 == 0) progress(f / total.toDouble())
            }
            codec.signalEndOfInputStream()
            drain(true)
        } finally {
            cache.values.forEach { it?.recycle() }
            try { codec.stop() } catch (_: Exception) {}
            codec.release()
            surface.release()
            try { muxer.stop() } catch (_: Exception) {}
            muxer.release()
        }
        progress(1.0)
    }

    private class Paints {
        val photo = Paint(Paint.FILTER_BITMAP_FLAG or Paint.ANTI_ALIAS_FLAG)
        val big = text(112f, Typeface.BOLD)
        val title = text(84f, Typeface.BOLD)
        val body = text(44f, Typeface.NORMAL).apply { color = 0xDDFFFFFF.toInt() }
        val chip = text(40f, Typeface.BOLD)
        val small = text(32f, Typeface.BOLD).apply { color = 0xCCFFFFFF.toInt() }
        val accent = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = ACCENT }
        val track = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0x44FFFFFF }
        val shadeTop = Paint().apply {
            shader = LinearGradient(0f, 0f, 0f, H * 0.3f, 0xB0000000.toInt(), 0, Shader.TileMode.CLAMP)
        }
        val shadeBottom = Paint().apply {
            shader = LinearGradient(0f, H * 0.62f, 0f, H.toFloat(), 0, 0xD0000000.toInt(), Shader.TileMode.CLAMP)
        }
        val veil = Paint().apply { color = Color.BLACK }

        private fun text(size: Float, style: Int) = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.WHITE
            textSize = size
            typeface = Typeface.create(Typeface.SANS_SERIF, style)
            setShadowLayer(10f, 0f, 2f, 0x88000000.toInt())
        }
    }

    /** [bitmap] filling the frame, zoomed by [zoom], at [alpha]. */
    private fun drawPhoto(canvas: Canvas, bitmap: Bitmap?, zoom: Float, alpha: Float, p: Paints) {
        if (bitmap == null) return
        val scale = maxOf(W / bitmap.width.toFloat(), H / bitmap.height.toFloat()) * zoom
        val m = Matrix().apply {
            postScale(scale, scale)
            postTranslate((W - bitmap.width * scale) / 2, (H - bitmap.height * scale) / 2)
        }
        p.photo.alpha = (alpha.coerceIn(0f, 1f) * 255).toInt()
        canvas.drawBitmap(bitmap, m, p.photo)
    }

    private fun titleCard(canvas: Canvas, title: String, subtitle: String, a: Float, p: Paints) {
        p.veil.alpha = (a * 110).toInt()
        canvas.drawRect(0f, 0f, W.toFloat(), H.toFloat(), p.veil)
        val alpha = (a * 255).toInt()
        p.title.alpha = alpha
        p.body.alpha = (a * 221).toInt()
        p.accent.alpha = alpha
        var y = H * 0.44f
        canvas.drawRoundRect(RectF(W / 2f - 60, y - 150, W / 2f + 60, y - 136), 7f, 7f, p.accent)
        for (line in wrap(title, p.title, W - 160f)) {
            canvas.drawText(line, (W - p.title.measureText(line)) / 2, y, p.title)
            y += 100
        }
        y += 10
        for (line in wrap(subtitle, p.body, W - 200f)) {
            canvas.drawText(line, (W - p.body.measureText(line)) / 2, y, p.body)
            y += 60
        }
        p.accent.alpha = 255
    }

    private fun captions(canvas: Canvas, frame: Frame, p: Paints) {
        canvas.drawRect(0f, 0f, W.toFloat(), H * 0.3f, p.shadeTop)
        canvas.drawRect(0f, H * 0.62f, W.toFloat(), H.toFloat(), p.shadeBottom)
        canvas.drawText(frame.top, 72f, 230f, p.big)
        canvas.drawText(frame.middle, 76f, 300f, p.body)
        if (frame.bottom.isNotEmpty()) {
            val w = p.chip.measureText(frame.bottom)
            val r = RectF(72f, H - 290f, 72f + w + 64f, H - 200f)
            canvas.drawRoundRect(r, 45f, 45f, p.accent)
            canvas.drawText(frame.bottom, r.left + 32f, r.bottom - 30f, p.chip)
        }
    }

    private fun timeline(canvas: Canvas, done: Float, p: Paints) {
        val left = 72f
        val right = W - 72f
        val y = H - 130f
        canvas.drawRoundRect(RectF(left, y, right, y + 10f), 5f, 5f, p.track)
        canvas.drawRoundRect(RectF(left, y, left + (right - left) * done.coerceIn(0f, 1f), y + 10f), 5f, 5f, p.accent)
    }

    private fun brand(canvas: Canvas, p: Paints) {
        val text = "FITNS"
        canvas.drawText(text, W - 72f - p.small.measureText(text), 110f, p.small)
    }

    private fun wrap(text: String, paint: Paint, width: Float): List<String> {
        val lines = mutableListOf<String>()
        var line = ""
        for (word in text.split(' ')) {
            val test = if (line.isEmpty()) word else "$line $word"
            if (paint.measureText(test) <= width || line.isEmpty()) {
                line = test
            } else {
                lines.add(line)
                line = word
            }
        }
        if (line.isNotEmpty()) lines.add(line)
        return lines
    }

    /** The photo at [path], upright and no bigger than the video needs. */
    private fun load(path: String): Bitmap? {
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(path, bounds)
        if (bounds.outWidth <= 0) return null
        var sample = 1
        while (bounds.outWidth / (sample * 2) >= W && bounds.outHeight / (sample * 2) >= H) sample *= 2
        val bitmap = BitmapFactory.decodeFile(path, BitmapFactory.Options().apply { inSampleSize = sample })
            ?: return null
        val turn = try {
            when (ExifInterface(path).getAttributeInt(ExifInterface.TAG_ORIENTATION, ExifInterface.ORIENTATION_NORMAL)) {
                ExifInterface.ORIENTATION_ROTATE_90 -> 90f
                ExifInterface.ORIENTATION_ROTATE_180 -> 180f
                ExifInterface.ORIENTATION_ROTATE_270 -> 270f
                else -> 0f
            }
        } catch (e: Exception) {
            0f
        }
        if (turn == 0f) return bitmap
        val upright = Bitmap.createBitmap(bitmap, 0, 0, bitmap.width, bitmap.height, Matrix().apply { postRotate(turn) }, true)
        if (upright !== bitmap) bitmap.recycle()
        return upright
    }

    /** Copies [file] into Movies/FITNS, where the gallery and other apps see it. */
    private fun publish(context: Context, file: File): String {
        val name = "FITNS transformation ${System.currentTimeMillis()}.mp4"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.MediaColumns.DISPLAY_NAME, name)
                put(MediaStore.MediaColumns.MIME_TYPE, "video/mp4")
                put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_MOVIES + "/FITNS")
            }
            val resolver = context.contentResolver
            val uri = resolver.insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, values)
                ?: throw IllegalStateException("can't save")
            resolver.openOutputStream(uri)?.use { out -> file.inputStream().use { it.copyTo(out) } }
            file.delete()
            return uri.toString()
        }
        val dir = context.getExternalFilesDir(Environment.DIRECTORY_MOVIES) ?: context.filesDir
        val target = File(dir, name)
        file.copyTo(target, overwrite = true)
        file.delete()
        return Uri.fromFile(target).toString()
    }
}
