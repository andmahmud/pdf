import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../controllers/qr_scanner_controller.dart';
import '../../core/constants/color_constants.dart';

class QrScannerScreen extends GetView<QrScannerController> {
  const QrScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Scanner'),
        actions: [
          Obx(() => IconButton(
                icon: Icon(
                  controller.isFlashOn.value
                      ? Icons.flash_on_rounded
                      : Icons.flash_off_rounded,
                  color: controller.isFlashOn.value
                      ? ColorConstants.warning
                      : null,
                ),
                onPressed: controller.toggleFlash,
              )),
          IconButton(
            icon: const Icon(Icons.flip_camera_android_rounded),
            onPressed: controller.switchCamera,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                MobileScanner(
                  controller: controller.mobileScannerController,
                  onDetect: controller.onDetect,
                ),
                IgnorePointer(
                  child: Center(
                    child: Container(
                      width: 260,
                      height: 260,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: CustomPaint(
                        painter: _QrOverlayPainter(),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Obx(() {
                    final code = controller.scannedCode.value;
                    if (code == null) return const SizedBox.shrink();
                    return Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: ColorConstants.accent,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                code.rawValue ?? "Unknown",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          Obx(() {
            if (controller.scanHistory.isEmpty) {
              return const SizedBox.shrink();
            }
            return Container(
              height: 180,
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark
                    ? ColorConstants.cardDark
                    : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: ColorConstants.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.history_rounded,
                            size: 18,
                            color: ColorConstants.primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Scan History',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ColorConstants.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.scanHistory.length.clamp(0, 3),
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                        indent: 48,
                      ),
                      itemBuilder: (context, index) {
                        final item = controller.scanHistory[index];
                        return ListTile(
                          dense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: item.startsWith('http')
                                  ? ColorConstants.primary.withValues(alpha: 0.1)
                                  : ColorConstants.accent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              item.startsWith('http')
                                  ? Icons.link_rounded
                                  : Icons.content_paste_rounded,
                              size: 18,
                              color: item.startsWith('http')
                                  ? ColorConstants.primary
                                  : ColorConstants.accent,
                            ),
                          ),
                          title: Text(
                            item,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: ColorConstants.textPrimary,
                            ),
                          ),
                          trailing: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: ColorConstants.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: ColorConstants.textSecondary,
                            ),
                          ),
                          onTap: () => controller.openResult(item),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _QrOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    const cornerLength = 30.0;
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
