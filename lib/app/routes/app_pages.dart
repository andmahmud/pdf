import 'package:get/get.dart';
import '../bindings/home_binding.dart';
import '../bindings/scanner_binding.dart';
import '../bindings/pdf_preview_binding.dart';
import '../bindings/ocr_binding.dart';
import '../bindings/qr_scanner_binding.dart';
import '../bindings/settings_binding.dart';
import '../bindings/recent_files_binding.dart';
import '../modules/splash/splash_screen.dart';
import '../modules/home/home_screen.dart';
import '../modules/scanner/scanner_screen.dart';
import '../modules/pdf_preview/pdf_preview_screen.dart';
import '../modules/ocr/ocr_screen.dart';
import '../modules/qr_scanner/qr_scanner_screen.dart';
import '../modules/settings/settings_screen.dart';
import '../modules/recent_files/recent_files_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.scanner,
      page: () => const ScannerScreen(),
      binding: ScannerBinding(),
    ),
    GetPage(
      name: AppRoutes.pdfPreview,
      page: () => const PdfPreviewScreen(),
      binding: PdfPreviewBinding(),
    ),
    GetPage(
      name: AppRoutes.ocr,
      page: () => const OcrScreen(),
      binding: OcrBinding(),
    ),
    GetPage(
      name: AppRoutes.qrScanner,
      page: () => const QrScannerScreen(),
      binding: QrScannerBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.recentFiles,
      page: () => const RecentFilesScreen(),
      binding: RecentFilesBinding(),
    ),
  ];
}
