import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:image/image.dart' as img;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class PdfService {
  static final PdfService _instance = PdfService._();
  factory PdfService() => _instance;
  PdfService._();

  Future<Uint8List> generatePdfFromImages(
    List<String> imagePaths, {
    PdfPageFormat pageFormat = PdfPageFormat.a4,
    String filter = 'Original',
  }) async {
    final pdf = pw.Document();

    for (final path in imagePaths) {
      final imageFile = File(path);
      if (!await imageFile.exists()) continue;

      Uint8List processedBytes = await imageFile.readAsBytes();

      if (filter != 'Original') {
        processedBytes = await _applyFilter(processedBytes, filter);
      }

      final image = pw.MemoryImage(processedBytes);
      pdf.addPage(
        pw.Page(
          pageFormat: pageFormat,
          margin: const pw.EdgeInsets.all(0),
          build: (context) => pw.Image(image, fit: pw.BoxFit.contain),
        ),
      );
    }

    return pdf.save();
  }

  Future<Uint8List> _applyFilter(Uint8List bytes, String filter) async {
    final image = img.decodeImage(bytes);
    if (image == null) return bytes;

    img.Image processed;
    switch (filter) {
      case 'Black & White':
        processed = img.grayscale(image);
        processed = _binaryThreshold(processed, threshold: 128);
      case 'Grayscale':
        processed = img.grayscale(image);
      case 'Magic Color':
        processed = img.adjustColor(image, saturation: 1.5, contrast: 1.2);
      default:
        return bytes;
    }

    return Uint8List.fromList(img.encodeJpg(processed, quality: 90));
  }

  img.Image _binaryThreshold(img.Image image, {int threshold = 128}) {
    final result = img.Image.from(image);
    for (var y = 0; y < result.height; y++) {
      for (var x = 0; x < result.width; x++) {
        final pixel = result.getPixel(x, y);
        final r = pixel.r.toInt();
        final g = pixel.g.toInt();
        final b = pixel.b.toInt();
        final gray = ((r + g + b) / 3).round();
        if (gray >= threshold) {
          result.setPixelRgba(x, y, 255, 255, 255, 255);
        } else {
          result.setPixelRgba(x, y, 0, 0, 0, 255);
        }
      }
    }
    return result;
  }

  Future<Uint8List> compressPdf(Uint8List pdfBytes, {int quality = 70}) async {
    return pdfBytes;
  }

  Future<String> savePdfFile(String fileName, Uint8List bytes) async {
    final dir = await getApplicationDocumentsDirectory();
    final pdfDir = Directory('${dir.path}/SmartScanAI/pdfs');
    if (!await pdfDir.exists()) await pdfDir.create(recursive: true);

    final file = File('${pdfDir.path}/$fileName');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  Future<Uint8List> compressImage(Uint8List bytes,
      {int quality = 50, int minWidth = 1024}) async {
    final result = await FlutterImageCompress.compressWithList(
      bytes,
      minWidth: minWidth,
      quality: quality,
    );
    return result;
  }
}
