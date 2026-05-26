import 'dart:io';
import 'package:path_provider/path_provider.dart';

class StorageService {
  static final StorageService _instance = StorageService._();
  factory StorageService() => _instance;
  StorageService._();

  late String _appDir;
  late String _scansDir;
  late String _pdfDir;

  Future<void> init() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    _appDir = '${appDocDir.path}/SmartScanAI';
    _scansDir = '$_appDir/scans';
    _pdfDir = '$_appDir/pdfs';

    for (final dir in [_appDir, _scansDir, _pdfDir]) {
      final d = Directory(dir);
      if (!await d.exists()) await d.create(recursive: true);
    }
  }

  String get scansDir => _scansDir;
  String get pdfDir => _pdfDir;

  Future<String> saveScanImage(String fileName, List<int> bytes) async {
    final file = File('$_scansDir/$fileName');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  Future<String> savePdfFile(String fileName, List<int> bytes) async {
    final file = File('$_pdfDir/$fileName');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  Future<void> deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  Future<int> getDirectorySize(String dirPath) async {
    final dir = Directory(dirPath);
    int size = 0;
    if (await dir.exists()) {
      await for (final entity in dir.list(recursive: true)) {
        if (entity is File) size += await entity.length();
      }
    }
    return size;
  }

  Future<void> clearAll() async {
    final scanDir = Directory(_scansDir);
    final pdfDir = Directory(_pdfDir);
    if (await scanDir.exists()) await scanDir.delete(recursive: true);
    if (await pdfDir.exists()) await pdfDir.delete(recursive: true);
    await Directory(_scansDir).create(recursive: true);
    await Directory(_pdfDir).create(recursive: true);
  }
}
