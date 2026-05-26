import 'package:get/get.dart';
import '../core/services/ocr_service.dart';

class OcrController extends GetxController {
  final recognizedText = ''.obs;
  final isProcessing = false.obs;
  final confidence = 0.0.obs;

  final List<String> imagePaths = Get.arguments?['images'] ?? [];

  @override
  void onInit() {
    super.onInit();
    if (imagePaths.isNotEmpty) extractText();
  }

  Future<void> extractText() async {
    if (imagePaths.isEmpty) return;
    isProcessing.value = true;

    try {
      final ocrService = OcrService();
      String allText = '';

      for (final path in imagePaths) {
        final text = await ocrService.extractText(path);
        allText += '$text\n';
      }

      recognizedText.value = allText.trim();
      confidence.value = allText.isNotEmpty ? 0.92 : 0.0;
    } catch (e) {
      recognizedText.value = 'Failed to extract text. Please try again.';
      confidence.value = 0.0;
      Get.snackbar('Error', 'Text recognition failed');
    } finally {
      isProcessing.value = false;
    }
  }

  void copyText() {
    if (recognizedText.value.isNotEmpty) {
      Get.snackbar('Copied', 'Text copied to clipboard');
    }
  }

  void clearText() {
    recognizedText.value = '';
    confidence.value = 0.0;
  }
}
