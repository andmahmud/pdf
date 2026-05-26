import 'dart:io';

class FileUtils {
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  static String getFileExtension(String path) {
    return path.split('.').last;
  }

  static String getFileName(String path) {
    return path.split(Platform.pathSeparator).last;
  }

  static String getFileNameWithoutExtension(String path) {
    final name = getFileName(path);
    final dotIndex = name.lastIndexOf('.');
    return dotIndex > 0 ? name.substring(0, dotIndex) : name;
  }

  static Future<int> getFileSize(String path) async {
    final file = File(path);
    if (await file.exists()) return await file.length();
    return 0;
  }
}
