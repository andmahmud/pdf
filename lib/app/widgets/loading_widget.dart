import 'package:flutter/material.dart';
import '../core/constants/color_constants.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;

  const LoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            color: ColorConstants.primary,
            strokeWidth: 3,
          ),
          if (message != null) ...[
            const SizedBox(height: 20),
            Text(
              message!,
              style: TextStyle(
                fontSize: 15,
                color: ColorConstants.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
