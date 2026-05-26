import 'package:flutter/material.dart';
import '../../../core/constants/color_constants.dart';
import '../../../data/models/scan_history.dart';

class RecentScanCard extends StatelessWidget {
  final ScanHistory scan;
  final VoidCallback? onTap;

  const RecentScanCard({super.key, required this.scan, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorConstants.divider.withValues(alpha: 0.5)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: scan.type == ScanHistoryType.pdf
                        ? const Color(0xFFFEE2E2)
                        : ColorConstants.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    scan.type == ScanHistoryType.pdf
                        ? Icons.picture_as_pdf
                        : Icons.document_scanner,
                    color: scan.type == ScanHistoryType.pdf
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
                        scan.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: ColorConstants.surface,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${scan.pageCount} pg',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: ColorConstants.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            scan.formattedDate,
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
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: ColorConstants.surface,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: ColorConstants.textSecondary,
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
