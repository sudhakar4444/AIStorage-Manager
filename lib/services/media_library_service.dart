import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

/// Platform boundary for Android MediaStore access.
///
/// The initial scaffold requests the runtime permission and exposes a
/// placeholder count until the native MediaStore query is implemented.
class MediaLibraryService {
  static const MethodChannel _channel = MethodChannel('com.fidexon.photomindai/media');

  Future<bool> requestImageAccess() async {
    final status = await Permission.photos.request();
    if (status.isGranted || status.isLimited) return true;

    // Android versions that expose storage permission through this plugin.
    final storage = await Permission.storage.request();
    return storage.isGranted || storage.isLimited;
  }

  Future<int> getImageCount() async {
    try {
      final count = await _channel.invokeMethod<int>('getImageCount');
      return count ?? 0;
    } on MissingPluginException {
      return 0;
    }
  }
}
