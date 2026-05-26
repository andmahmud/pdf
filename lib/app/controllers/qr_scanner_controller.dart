import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScannerController extends GetxController {
  final scannedCode = Rxn<Barcode>();
  final isFlashOn = false.obs;
  final scanHistory = <String>[].obs;

  MobileScannerController? mobileScannerController;

  @override
  void onInit() {
    super.onInit();
    mobileScannerController = MobileScannerController();
  }

  void onDetect(BarcodeCapture capture) {
    final barcode = capture.barcodes.firstOrNull;
    if (barcode == null) return;

    scannedCode.value = barcode;
    final rawValue = barcode.rawValue;
    if (rawValue != null && !scanHistory.contains(rawValue)) {
      scanHistory.add(rawValue);
    }
  }

  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    mobileScannerController?.toggleTorch();
  }

  void switchCamera() {
    mobileScannerController?.switchCamera();
  }

  void copyResult(String text) {
    Get.snackbar('Copied', 'QR code content copied');
  }

  void openResult(String text) {
    if (text.startsWith('http://') || text.startsWith('https://')) {
      Get.snackbar('Opening URL', text);
    } else {
      copyResult(text);
    }
  }

  @override
  void onClose() {
    mobileScannerController?.dispose();
    super.onClose();
  }
}
