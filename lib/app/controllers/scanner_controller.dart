import 'dart:io';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import '../core/utils/image_utils.dart';
import '../core/services/storage_service.dart';
import '../data/models/scanned_document.dart';

class ScannerController extends GetxController {
  final scannedPages = <ScannedDocument>[].obs;
  final isCameraReady = false.obs;
  final isScanning = false.obs;
  final flashEnabled = false.obs;
  final selectedFilter = 'Original'.obs;
  final currentZoom = 1.0.obs;

  CameraController? cameraController;
  List<CameraDescription>? cameras;

  final List<String> filters = [
    'Original',
    'Magic Color',
    'Black & White',
    'Grayscale',
  ];

  @override
  void onInit() {
    super.onInit();
    initCamera();
  }

  Future<void> initCamera() async {
    try {
      cameras = await availableCameras();
      if (cameras != null && cameras!.isNotEmpty) {
        cameraController = CameraController(
          cameras!.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
            orElse: () => cameras!.first,
          ),
          ResolutionPreset.high,
          enableAudio: false,
        );
        await cameraController!.initialize();
        isCameraReady.value = true;
        update();
      }
    } catch (e) {
      isCameraReady.value = false;
    }
  }

  Future<void> captureDocument() async {
    if (cameraController == null || !cameraController!.value.isInitialized) return;

    isScanning.value = true;

    try {
      final XFile photo = await cameraController!.takePicture();
      final file = File(photo.path);
      final resizedFile = await ImageUtils.resizeImage(file);

      final bytes = await resizedFile.readAsBytes();
      final processedBytes = await ImageUtils.applyFilter(bytes, selectedFilter.value);
      final thumbBytes = await ImageUtils.createThumbnail(processedBytes);

      final storage = StorageService();
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final imagePath = await storage.saveScanImage('scan_$id.jpg', processedBytes);
      final thumbPath = await storage.saveScanImage('thumb_$id.jpg', thumbBytes);

      scannedPages.add(ScannedDocument(
        id: id,
        imagePath: imagePath,
        thumbnailPath: thumbPath,
        filter: selectedFilter.value,
      ));
    } catch (e) {
      Get.snackbar('Error', 'Failed to capture document');
    } finally {
      isScanning.value = false;
    }
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void toggleFlash() {
    if (cameraController == null) return;
    flashEnabled.value = !flashEnabled.value;
    cameraController!.setFlashMode(
      flashEnabled.value ? FlashMode.torch : FlashMode.off,
    );
  }

  void setZoom(double zoom) {
    currentZoom.value = zoom;
    cameraController?.setZoomLevel(zoom);
  }

  void removePage(int index) {
    if (index >= 0 && index < scannedPages.length) {
      scannedPages.removeAt(index);
    }
  }

  Future<void> reorderPages(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    scannedPages.insert(newIndex, scannedPages.removeAt(oldIndex));
    return Future.value();
  }

  @override
  void onClose() {
    cameraController?.dispose();
    super.onClose();
  }
}
