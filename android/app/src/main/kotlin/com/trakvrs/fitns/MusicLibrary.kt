package com.trakvrs.fitns

import android.Manifest
import android.content.ContentUris
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import android.util.Size
import java.io.ByteArrayOutputStream

/**
 * The songs on this phone, from Android's media library: title, artist,
 * album, length, folder and when added — read with the audio permission,
 * never copied. Album covers come shrunk, for lists.
 */
object MusicLibrary {
    val permission: String =
        if (Build.VERSION.SDK_INT >= 33) Manifest.permission.READ_MEDIA_AUDIO else Manifest.permission.READ_EXTERNAL_STORAGE

    fun allowed(context: Context): Boolean =
        context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    /** Every song (music only: no ringtones or voice notes), A to Z. */
    fun songs(context: Context): List<Map<String, Any?>> {
        if (!allowed(context)) return emptyList()
        val columns = mutableListOf(
            MediaStore.Audio.Media._ID,
            MediaStore.Audio.Media.TITLE,
            MediaStore.Audio.Media.ARTIST,
            MediaStore.Audio.Media.ALBUM,
            MediaStore.Audio.Media.ALBUM_ID,
            MediaStore.Audio.Media.DURATION,
            MediaStore.Audio.Media.DATE_ADDED,
            MediaStore.Audio.Media.TRACK,
        )
        val folderColumn = if (Build.VERSION.SDK_INT >= 29) {
            MediaStore.Audio.Media.RELATIVE_PATH
        } else {
            @Suppress("DEPRECATION")
            MediaStore.Audio.Media.DATA
        }
        columns.add(folderColumn)
        val out = mutableListOf<Map<String, Any?>>()
        try {
            context.contentResolver.query(
                MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                columns.toTypedArray(),
                "${MediaStore.Audio.Media.IS_MUSIC} != 0 AND ${MediaStore.Audio.Media.DURATION} >= 30000",
                null,
                "${MediaStore.Audio.Media.TITLE} COLLATE NOCASE ASC",
            )?.use { c ->
                while (c.moveToNext()) {
                    val id = c.getLong(0)
                    val rawFolder = c.getString(8) ?: ""
                    val folder = if (Build.VERSION.SDK_INT >= 29) {
                        rawFolder.trimEnd('/').substringAfterLast('/')
                    } else {
                        rawFolder.substringBeforeLast('/').substringAfterLast('/')
                    }
                    val artist = c.getString(2)?.takeUnless { it == "<unknown>" }
                    out.add(
                        mapOf(
                            "uri" to ContentUris.withAppendedId(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, id).toString(),
                            "title" to (c.getString(1) ?: "Song"),
                            "artist" to artist,
                            "album" to c.getString(3),
                            "albumId" to c.getLong(4),
                            "durationMs" to c.getLong(5),
                            "added" to c.getLong(6) * 1000,
                            "track" to c.getInt(7) % 1000,
                            "folder" to folder.ifBlank { "Music" },
                        ),
                    )
                }
            }
        } catch (e: Exception) {
            // The library can't be read right now: none.
        }
        return out
    }

    /** The album's cover, about [size] px, as JPEG; null when it has none. */
    fun albumArt(context: Context, albumId: Long, size: Int): ByteArray? {
        val bitmap: Bitmap? = try {
            if (Build.VERSION.SDK_INT >= 29) {
                val uri = ContentUris.withAppendedId(MediaStore.Audio.Albums.EXTERNAL_CONTENT_URI, albumId)
                context.contentResolver.loadThumbnail(uri, Size(size, size), null)
            } else {
                val uri = Uri.parse("content://media/external/audio/albumart/$albumId")
                context.contentResolver.openInputStream(uri)?.use { stream ->
                    BitmapFactory.decodeStream(stream)
                }
            }
        } catch (e: Exception) {
            null
        }
        bitmap ?: return null
        val scaled = if (bitmap.width > size * 2) {
            Bitmap.createScaledBitmap(bitmap, size, size * bitmap.height / bitmap.width, true)
        } else {
            bitmap
        }
        val out = ByteArrayOutputStream()
        scaled.compress(Bitmap.CompressFormat.JPEG, 88, out)
        return out.toByteArray()
    }
}
