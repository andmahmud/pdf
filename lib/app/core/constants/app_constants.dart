class AppConstants {
  static const String appName = 'SmartScan AI';
  static const String appVersion = '1.0.0';
  static const String dbName = 'smartscan.db';
  static const int dbVersion = 1;
  static const String tableRecentScans = 'recent_scans';
  static const String tablePdfFiles = 'pdf_files';

  static const List<String> scanFilters = [
    'Original',
    'Magic Color',
    'Black & White',
    'Grayscale',
  ];

  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
}
