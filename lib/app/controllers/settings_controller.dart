import 'package:get/get.dart';
import '../core/theme/theme_controller.dart';
import '../core/services/storage_service.dart';
import '../core/constants/app_constants.dart';

class SettingsController extends GetxController {
  final themeController = Get.find<ThemeController>();
  final cacheSize = '0 B'.obs;

  @override
  void onInit() {
    super.onInit();
    loadCacheSize();
  }

  Future<void> loadCacheSize() async {
    try {
      final storage = StorageService();
      final size = await storage.getDirectorySize(storage.scansDir);
      cacheSize.value = _formatBytes(size);
    } catch (_) {
      cacheSize.value = '0 B';
    }
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  void toggleDarkMode() {
    themeController.toggleTheme();
  }

  Future<void> clearCache() async {
    try {
      final storage = StorageService();
      await storage.clearAll();
      cacheSize.value = '0 B';
      Get.snackbar('Success', 'Cache cleared successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to clear cache');
    }
  }

  void showAbout() {
    Get.defaultDialog(
      title: 'About',
      middleText: '${AppConstants.appName}\nVersion ${AppConstants.appVersion}\n\nA modern document scanner app.',
    );
  }

  void rateApp() {}

  void shareApp() {}
}
