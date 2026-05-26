import 'package:flutter/material.dart';
import '../../../core/constants/color_constants.dart';

class FilterSelector extends StatelessWidget {
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const FilterSelector({
    super.key,
    required this.filters,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter == selectedFilter;
          return GestureDetector(
            onTap: () => onFilterChanged(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: 80,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? ColorConstants.primaryGradient
                    : null,
                color: isSelected
                    ? null
                    : theme.brightness == Brightness.dark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : ColorConstants.divider.withValues(alpha: 0.5),
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: ColorConstants.primary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _getFilterIcon(index),
                    size: 22,
                    color: isSelected
                        ? Colors.white
                        : theme.brightness == Brightness.dark
                            ? Colors.white70
                            : ColorConstants.textSecondary,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    filter,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : theme.brightness == Brightness.dark
                              ? Colors.white70
                              : ColorConstants.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getFilterIcon(int index) {
    switch (index) {
      case 0: return Icons.image_rounded;
      case 1: return Icons.auto_fix_high_rounded;
      case 2: return Icons.format_bold_rounded;
      case 3: return Icons.blur_on_rounded;
      default: return Icons.filter_alt_rounded;
    }
  }
}
