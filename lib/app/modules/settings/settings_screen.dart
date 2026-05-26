import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/color_constants.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSection(context, theme, 'Appearance', [
            _buildSwitchTile(
              theme,
              icon: Icons.dark_mode_rounded,
              title: 'Dark Mode',
              subtitle: 'Switch to dark theme',
              value: controller.themeController.isDarkMode.value,
              onChanged: (_) => controller.toggleDarkMode(),
            ),
          ]),
          const SizedBox(height: 20),
          _buildSection(context, theme, 'Storage', [
            _buildInfoTile(
              theme,
              icon: Icons.storage_rounded,
              title: 'Cache Size',
              subtitle: controller.cacheSize.value,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                height: 1,
                color: ColorConstants.divider.withValues(alpha: 0.5),
              ),
            ),
            _buildActionTile(
              theme,
              icon: Icons.delete_outline_rounded,
              title: 'Clear Cache',
              subtitle: 'Remove all temporary files',
              onTap: controller.clearCache,
              iconColor: ColorConstants.error,
            ),
          ]),
          const SizedBox(height: 20),
          _buildSection(context, theme, 'Preferences', [
            _buildSwitchTile(
              theme,
              icon: Icons.compress_rounded,
              title: 'Auto-Compress',
              subtitle: 'Compress images before PDF conversion',
              value: true,
              onChanged: (_) {},
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                height: 1,
                color: ColorConstants.divider.withValues(alpha: 0.5),
              ),
            ),
            _buildSwitchTile(
              theme,
              icon: Icons.hdr_auto_rounded,
              title: 'Auto-Enhance',
              subtitle: 'Auto-enhance scanned documents',
              value: true,
              onChanged: (_) {},
            ),
          ]),
          const SizedBox(height: 20),
          _buildSection(context, theme, 'About', [
            _buildInfoTile(
              theme,
              icon: Icons.info_outline_rounded,
              title: 'App Version',
              subtitle: AppConstants.appVersion,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                height: 1,
                color: ColorConstants.divider.withValues(alpha: 0.5),
              ),
            ),
            _buildActionTile(
              theme,
              icon: Icons.star_outline_rounded,
              title: 'Rate the App',
              subtitle: 'Share your feedback',
              onTap: controller.rateApp,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Divider(
                height: 1,
                color: ColorConstants.divider.withValues(alpha: 0.5),
              ),
            ),
            _buildActionTile(
              theme,
              icon: Icons.share_rounded,
              title: 'Share App',
              subtitle: 'Tell others about SmartScan AI',
              onTap: controller.shareApp,
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    ThemeData theme,
    String title,
    List<Widget> tiles,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorConstants.primary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark
                ? ColorConstants.cardDark
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: ColorConstants.divider.withValues(alpha: 0.5),
            ),
          ),
          child: ListTileTheme(
            tileColor: theme.brightness == Brightness.dark
                ? ColorConstants.cardDark
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: tiles,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorConstants.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: ColorConstants.primary),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: ColorConstants.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: ColorConstants.textSecondary.withValues(alpha: 0.8),
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeTrackColor: ColorConstants.primary.withValues(alpha: 0.5),
      activeThumbColor: ColorConstants.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget _buildInfoTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorConstants.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: ColorConstants.primary),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: ColorConstants.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: ColorConstants.textSecondary.withValues(alpha: 0.8),
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget _buildActionTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: (iconColor ?? ColorConstants.primary).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: iconColor ?? ColorConstants.primary,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: ColorConstants.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: ColorConstants.textSecondary.withValues(alpha: 0.8),
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        size: 18,
        color: ColorConstants.textSecondary.withValues(alpha: 0.5),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
