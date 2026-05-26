import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import '../core/services/pdf_service.dart';
import '../data/models/pdf_file.dart';
import '../data/models/scanned_document.dart';

class PdfPreviewController extends GetxController {
  final pdfFile = Rxn<PdfFile>();
  final isGenerating = false.obs;
  final pageCount = 0.obs;
  final currentPage = 0.obs;
  final pdfBytes = Rx<Uint8List?>(null);

  final List<ScannedDocument> scannedPages = Get.arguments?['pages'] ?? [];
  final String fileName = 'Scan_${DateTime.now().millisecondsSinceEpoch}';

  @override
  void onInit() {
    super.onInit();
    generatePdf();
  }

  Future<void> generatePdf() async {
    if (scannedPages.isEmpty) return;
    isGenerating.value = true;

    try {
      final pdfService = PdfService();
      final imagePaths = scannedPages.map((p) => p.imagePath).toList();
      final filter = scannedPages.first.filter;

      final bytes = await pdfService.generatePdfFromImages(
        imagePaths,
        filter: filter,
      );

      pdfBytes.value = bytes;
      pageCount.value = scannedPages.length;
    } catch (e) {
      Get.snackbar('Error', 'Failed to generate PDF');
    } finally {
      isGenerating.value = false;
    }
  }

  Future<void> savePdf() async {
    if (pdfBytes.value == null) return;
    isGenerating.value = true;

    try {
      final pdfService = PdfService();
      final path = await pdfService.savePdfFile('$fileName.pdf', pdfBytes.value!);

      pdfFile.value = PdfFile(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: '$fileName.pdf',
        path: path,
        pageCount: pageCount.value,
        sourceImageIds: scannedPages.map((p) => p.id).toList(),
      );

      Get.snackbar('Success', 'PDF saved successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save PDF');
    } finally {
      isGenerating.value = false;
    }
  }

  Future<void> sharePdf() async {
    if (pdfFile.value == null) return;
    try {
      await Share.shareXFiles([XFile(pdfFile.value!.path)]);
    } catch (e) {
      Get.snackbar('Error', 'Failed to share PDF');
    }
  }

  Future<void> printPdf() async {
    if (pdfBytes.value == null) return;
    try {
      await Printing.layoutPdf(
        onLayout: (_) => pdfBytes.value!,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to print PDF');
    }
  }

  void goToPage(int page) {
    currentPage.value = page;
  }

  void openPdfInViewer() {}
}
