import 'package:get/get.dart';
import '../data/models/scan_history.dart';

class HomeController extends GetxController {
  final recentScans = <ScanHistory>[].obs;
  final isLoading = false.obs;
  final scanCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadRecentScans();
  }

  void loadRecentScans() {
    isLoading.value = true;
    recentScans.value = [];
    scanCount.value = 0;
    isLoading.value = false;
  }

  void navigateToScanner() {
    Get.toNamed('/scanner');
  }

  void navigateToQrScanner() {
    Get.toNamed('/qr-scanner');
  }

  void navigateToRecentFiles() {
    Get.toNamed('/recent-files');
  }

  void navigateToSettings() {
    Get.toNamed('/settings');
  }

  void openScan(ScanHistory scan) {}
}
