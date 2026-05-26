import 'package:get/get.dart';
import '../data/models/scan_history.dart';

class RecentFilesController extends GetxController {
  final files = <ScanHistory>[].obs;
  final isLoading = false.obs;
  final isEmpty = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadFiles();
  }

  void loadFiles() {
    isLoading.value = true;
    isEmpty.value = files.isEmpty;
    isLoading.value = false;
  }

  void deleteFile(ScanHistory file) {
    files.removeWhere((f) => f.id == file.id);
    isEmpty.value = files.isEmpty;
    Get.snackbar('Deleted', 'File removed successfully');
  }

  void openFile(ScanHistory file) {
    Get.toNamed('/pdf-preview', arguments: {'historyId': file.id});
  }

  void shareFile(ScanHistory file) {
    Get.snackbar('Share', 'Sharing ${file.title}');
  }

  void sortByDate() {
    files.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  void sortByName() {
    files.sort((a, b) => a.title.compareTo(b.title));
  }

  void clearAll() {
    files.clear();
    isEmpty.value = true;
    Get.snackbar('Cleared', 'All files removed');
  }
}
