import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/color_constants.dart';

class AppDialog {
  static void showLoading({String message = 'Loading...'}) {
    Get.dialog(
      barrierDismissible: false,
      PopScope(
        canPop: false,
        child: Center(
          child: Material(
            color: Get.context!.theme.brightness == Brightness.dark
                ? ColorConstants.cardDark
                : ColorConstants.cardLight,
            borderRadius: BorderRadius.circular(24),
            elevation: 8,
            shadowColor: Colors.black.withValues(alpha: 0.15),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    color: ColorConstants.primary,
                    strokeWidth: 3,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorConstants.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFFEF2F2),
      colorText: const Color(0xFF991B1B),
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.error_outline, color: ColorConstants.error),
    );
  }

  static void showSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFF0FDF4),
      colorText: const Color(0xFF166534),
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.check_circle_outline, color: ColorConstants.accent),
    );
  }

  static void showConfirm(
    String title,
    String message, {
    required VoidCallback onConfirm,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) {
    Get.defaultDialog(
      title: title,
      middleText: message,
      textConfirm: confirmText,
      textCancel: cancelText,
      confirmTextColor: Colors.white,
      buttonColor: ColorConstants.primary,
      cancelTextColor: ColorConstants.textSecondary,
      radius: 20,
      onConfirm: () {
        Get.back();
        onConfirm();
      },
    );
  }
}
