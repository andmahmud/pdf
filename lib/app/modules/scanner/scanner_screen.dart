import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import '../../controllers/scanner_controller.dart';
import '../../routes/app_routes.dart';
import '../../core/constants/color_constants.dart';
import 'widgets/filter_selector.dart';

class ScannerScreen extends GetView<ScannerController> {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context, theme),
            Expanded(
              child: Obx(() {
                if (!controller.isCameraReady.value) {
                  return _buildCameraLoading(theme);
                }
                return _buildCameraPreview(context, theme);
              }),
            ),
            Obx(() => FilterSelector(
                  filters: controller.filters,
                  selectedFilter: controller.selectedFilter.value,
                  onFilterChanged: controller.setFilter,
                )),
            _buildBottomControls(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _RoundIconButton(
            icon: Icons.arrow_back_rounded,
            onTap: () => Get.back(),
            theme: theme,
          ),
          Text(
            'Scan Document',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorConstants.textPrimary,
            ),
          ),
          Obx(() => _RoundIconButton(
            icon: controller.flashEnabled.value
                ? Icons.flash_on_rounded
                : Icons.flash_off_rounded,
            iconColor: controller.flashEnabled.value
                ? ColorConstants.warning
                : null,
            onTap: controller.toggleFlash,
            theme: theme,
          )),
        ],
      ),
    );
  }

  Widget _buildCameraLoading(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            color: ColorConstants.primary,
            strokeWidth: 3,
          ),
          const SizedBox(height: 20),
          Text(
            'Initializing camera...',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: ColorConstants.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraPreview(BuildContext context, ThemeData theme) {
    return Obx(() {
      if (controller.cameraController == null) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: ColorConstants.error.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.camera_alt_outlined,
                    size: 40, color: ColorConstants.error),
              ),
              const SizedBox(height: 12),
              Text('Camera not available',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ColorConstants.textSecondary,
                  )),
            ],
          ),
        );
      }
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: CameraPreview(controller.cameraController!),
          ),
          if (controller.isScanning.value)
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.info_outline, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text(
                      'Align document within frame',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.82,
                height: MediaQuery.of(context).size.height * 0.38,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.6),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomPaint(
                  painter: _ScannerOverlayPainter(),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildBottomControls(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Row(
        children: [
          Obx(() {
            final pages = controller.scannedPages;
            return Material(
              color: theme.brightness == Brightness.dark
                  ? Colors.white.withValues(alpha: 0.1)
                  : ColorConstants.cardLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: ColorConstants.divider.withValues(alpha: 0.5),
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  if (pages.isNotEmpty) {
                    Get.toNamed(AppRoutes.pdfPreview, arguments: {'pages': pages});
                  }
                },
                child: Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  child: pages.isNotEmpty
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${pages.length}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: ColorConstants.primary,
                              ),
                            ),
                            Text(
                              'pgs',
                              style: TextStyle(
                                fontSize: 9,
                                color: ColorConstants.textSecondary,
                              ),
                            ),
                          ],
                        )
                      : Icon(Icons.splitscreen_rounded,
                          color: ColorConstants.textSecondary, size: 22),
                ),
              ),
            );
          }),
          const Spacer(),
          GestureDetector(
            onTap: controller.captureDocument,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: ColorConstants.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: ColorConstants.primary.withValues(alpha: 0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: ColorConstants.primary,
                  size: 30,
                ),
              ),
            ),
          ),
          const Spacer(),
          Material(
            color: theme.brightness == Brightness.dark
                ? Colors.white.withValues(alpha: 0.1)
                : ColorConstants.cardLight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: ColorConstants.divider.withValues(alpha: 0.5),
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {},
              child: Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.auto_fix_high_rounded,
                  color: ColorConstants.textSecondary,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final ThemeData theme;
  final Color? iconColor;

  const _RoundIconButton({
    required this.icon,
    required this.onTap,
    required this.theme,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: theme.brightness == Brightness.dark
          ? Colors.white.withValues(alpha: 0.1)
          : ColorConstants.cardLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: ColorConstants.divider.withValues(alpha: 0.3),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: Icon(
            icon,
            color: iconColor ?? ColorConstants.textPrimary,
            size: 22,
          ),
        ),
      ),
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    const cornerLength = 25.0;
    final w = size.width;
    final h = size.height;

    canvas.drawPath(Path()
      ..moveTo(0, cornerLength)
      ..lineTo(0, 0)
      ..lineTo(cornerLength, 0), paint);
    canvas.drawPath(Path()
      ..moveTo(w - cornerLength, 0)
      ..lineTo(w, 0)
      ..lineTo(w, cornerLength), paint);
    canvas.drawPath(Path()
      ..moveTo(w, h - cornerLength)
      ..lineTo(w, h)
      ..lineTo(w - cornerLength, h), paint);
    canvas.drawPath(Path()
      ..moveTo(cornerLength, h)
      ..lineTo(0, h)
      ..lineTo(0, h - cornerLength), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
