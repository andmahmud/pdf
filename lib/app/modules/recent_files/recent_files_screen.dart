import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/recent_files_controller.dart';
import '../../data/models/scan_history.dart';
import '../../core/constants/color_constants.dart';
import '../../widgets/empty_state.dart';

class RecentFilesScreen extends GetView<RecentFilesController> {
  const RecentFilesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recent Files'),
        actions: [
          Obx(() => controller.files.isNotEmpty
              ? _IconActionButton(
                  icon: Icons.delete_sweep_rounded,
                  onPressed: controller.clearAll,
                )
              : const SizedBox.shrink()),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'date') controller.sortByDate();
              if (value == 'name') controller.sortByName();
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'date',
                child: Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 18),
                    SizedBox(width: 10),
                    Text('Sort by Date'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'name',
                child: Row(
                  children: [
                    Icon(Icons.sort_by_alpha_outlined, size: 18),
                    SizedBox(width: 10),
                    Text('Sort by Name'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: ColorConstants.primary,
              strokeWidth: 3,
            ),
          );
        }

        if (controller.files.isEmpty) {
          return EmptyState(
            icon: Icons.folder_open_rounded,
            title: 'No files yet',
            subtitle: 'Scanned documents and PDFs\nwill appear here',
            onAction: () => Get.back(),
            actionLabel: 'Scan a Document',
          );
        }

        return RefreshIndicator(
          onRefresh: () async => controller.loadFiles(),
          color: ColorConstants.primary,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.files.length,
            itemBuilder: (context, index) {
              final file = controller.files[index];
              return _buildFileTile(context, theme, file);
            },
          ),
        );
      }),
    );
  }

  Widget _buildFileTile(BuildContext context, ThemeData theme, ScanHistory file) {
    return Dismissible(
      key: Key(file.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: ColorConstants.error,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 24),
      ),
      onDismissed: (_) => controller.deleteFile(file),
      child: Material(
        color: theme.brightness == Brightness.dark
            ? ColorConstants.cardDark
            : ColorConstants.cardLight,
        borderRadius: BorderRadius.circular(18),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: ColorConstants.divider.withValues(alpha: 0.5),
          ),
        ),
        child: InkWell(
          onTap: () => controller.openFile(file),
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: file.type == ScanHistoryType.pdf
                          ? const Color(0xFFFEE2E2)
                          : ColorConstants.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      file.type == ScanHistoryType.pdf
                          ? Icons.picture_as_pdf
                          : Icons.document_scanner_rounded,
                      color: file.type == ScanHistoryType.pdf
                          ? const Color(0xFFEF4444)
                          : ColorConstants.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          file.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: ColorConstants.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: ColorConstants.surface,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '${file.pageCount} pg',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: ColorConstants.textSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              file.formattedDate,
                              style: TextStyle(
                                fontSize: 12,
                                color: ColorConstants.textSecondary.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: ColorConstants.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'share') controller.shareFile(file);
                        if (value == 'delete') controller.deleteFile(file);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      itemBuilder: (_) => [
                        const PopupMenuItem(
                          value: 'share',
                          child: Row(
                            children: [
                              Icon(Icons.share_outlined, size: 18),
                              SizedBox(width: 10),
                              Text('Share'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline, size: 18, color: ColorConstants.error),
                              SizedBox(width: 10),
                              Text('Delete', style: TextStyle(color: ColorConstants.error)),
                            ],
                          ),
                        ),
                      ],
                      child: const Icon(
                        Icons.more_horiz_rounded,
                        color: ColorConstants.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
    );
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
