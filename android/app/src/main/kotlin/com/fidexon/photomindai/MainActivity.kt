package com.fidexon.photomindai

import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "com.fidexon.photomindai/media"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getImageCount" -> {
                        try {
                            val projection = arrayOf(MediaStore.Images.Media._ID)
                            val count = contentResolver.query(
                                MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                                projection,
                                null,
                                null,
                                null
                            )?.use { cursor -> cursor.count } ?: 0
                            result.success(count)
                        } catch (exception: SecurityException) {
                            result.error("MEDIA_PERMISSION_DENIED", "Photo access is not available.", null)
                        } catch (exception: Exception) {
                            result.error("MEDIA_QUERY_FAILED", "Unable to read the media library.", null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
