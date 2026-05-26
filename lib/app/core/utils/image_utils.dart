import 'dart:io';
import 'dart:typed_data';
import 'dart:math';
import 'package:image/image.dart' as img;
import 'package:flutter_image_compress/flutter_image_compress.dart';

class ImageUtils {
  static Future<File> resizeImage(File file, {int maxWidth = 1920}) async {
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes);
    if (image == null) return file;

    final ratio = min(maxWidth / image.width, 1.0);
    if (ratio >= 1.0) return file;

    final newWidth = (image.width * ratio).round();
    final newHeight = (image.height * ratio).round();
    final resized = img.copyResize(image, width: newWidth, height: newHeight);

    final compressed = await FlutterImageCompress.compressWithList(
      Uint8List.fromList(img.encodeJpg(resized)),
      quality: 85,
    );

    await file.writeAsBytes(compressed);
    return file;
  }

  static Future<Uint8List> applyFilter(Uint8List bytes, String filter) async {
    final image = img.decodeImage(bytes);
    if (image == null) return bytes;

    img.Image processed;
    switch (filter) {
      case 'Black & White':
        processed = img.grayscale(image);
        processed = _binaryThreshold(processed, threshold: 128);
        break;
      case 'Grayscale':
        processed = img.grayscale(image);
        break;
      case 'Magic Color':
        processed = img.adjustColor(image, saturation: 1.4, contrast: 1.1);
        processed = img.adjustColor(processed, brightness: 0.05);
        break;
      case 'Original':
      default:
        return bytes;
    }

    return Uint8List.fromList(img.encodeJpg(processed, quality: 92));
  }

  static img.Image _binaryThreshold(img.Image image, {int threshold = 128}) {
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

  static Future<Uint8List> createThumbnail(Uint8List bytes, {int width = 200}) async {
    final image = img.decodeImage(bytes);
    if (image == null) return bytes;

    final ratio = width / image.width;
    final newHeight = (image.height * ratio).round();
    final thumb = img.copyResize(image, width: width, height: newHeight);

    return Uint8List.fromList(img.encodeJpg(thumb, quality: 70));
  }
}
