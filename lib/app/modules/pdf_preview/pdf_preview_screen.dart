import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/pdf_preview_controller.dart';
import '../../core/constants/color_constants.dart';

class PdfPreviewScreen extends GetView<PdfPreviewController> {
  const PdfPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Preview'),
        actions: [
          Obx(() => controller.pdfFile.value != null
              ? _IconActionButton(
                  icon: Icons.share_rounded,
                  onPressed: controller.sharePdf,
                )
              : const SizedBox.shrink()),
          Obx(() => controller.pdfFile.value != null
              ? _IconActionButton(
                  icon: Icons.print_rounded,
                  onPressed: controller.printPdf,
                )
              : const SizedBox.shrink()),
        ],
      ),
      body: Obx(() {
        if (controller.isGenerating.value) {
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
                  'Generating PDF...',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ColorConstants.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        if (controller.pdfBytes.value == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ColorConstants.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf_outlined,
                    size: 48,
                    color: ColorConstants.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No document to preview',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ColorConstants.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark
                      ? ColorConstants.cardDark
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: PdfPreview(
                    pdfBytes: controller.pdfBytes.value,
                    onPageChanged: controller.goToPage,
                  ),
                ),
              ),
            ),
            _buildPageIndicator(theme),
            _buildActionButtons(theme),
          ],
        );
      }),
    );
  }

  Widget _buildPageIndicator(ThemeData theme) {
    return Obx(() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: ColorConstants.divider.withValues(alpha: 0.5),
                  ),
                ),
                child: IconButton(
                  icon: const Icon(Icons.chevron_left),
                  color: controller.currentPage.value > 0
                      ? ColorConstants.primary
                      : ColorConstants.textSecondary.withValues(alpha: 0.5),
                  onPressed: controller.currentPage.value > 0
                      ? () => controller.goToPage(controller.currentPage.value - 1)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: ColorConstants.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 16,
                      color: ColorConstants.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Page ${controller.currentPage.value + 1} of ${controller.pageCount.value}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: ColorConstants.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: ColorConstants.divider.withValues(alpha: 0.5),
                  ),
                ),
                child: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  color: controller.currentPage.value < controller.pageCount.value - 1
                      ? ColorConstants.primary
                      : ColorConstants.textSecondary.withValues(alpha: 0.5),
                  onPressed: controller.currentPage.value < controller.pageCount.value - 1
                      ? () => controller.goToPage(controller.currentPage.value + 1)
                      : null,
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildActionButtons(ThemeData theme) {
    return Obx(() => Container(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: controller.scannedPages.isNotEmpty
                      ? () => Get.back()
                      : null,
                  icon: const Icon(Icons.edit_rounded, size: 20),
                  label: const Text('Edit Pages'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: controller.pdfFile.value == null
                      ? controller.savePdf
                      : null,
                  icon: Icon(
                    controller.pdfFile.value == null
                        ? Icons.save_rounded
                        : Icons.check_circle_rounded,
                    size: 20,
                  ),
                  label: Text(
                    controller.pdfFile.value == null ? 'Save PDF' : 'Saved',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

class _IconActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _IconActionButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Material(
        color: ColorConstants.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            child: Icon(icon, size: 20, color: ColorConstants.textSecondary),
          ),
        ),
      ),
    );
  }
}

class PdfPreview extends StatelessWidget {
  final List<int>? pdfBytes;
  final ValueChanged<int>? onPageChanged;

  const PdfPreview({super.key, this.pdfBytes, this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    if (pdfBytes == null) {
      return const Center(child: Text('No PDF to preview'));
    }
    return Container(
      color: Colors.transparent,
      child: CustomPaint(
        size: Size.infinite,
        painter: PdfPagePainter(pdfBytes: pdfBytes!),
      ),
    );
  }
}

class PdfPagePainter extends CustomPainter {
  final List<int> pdfBytes;
  PdfPagePainter({required this.pdfBytes});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant PdfPagePainter oldDelegate) => false;
}
