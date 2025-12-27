import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'custom_circle_button.dart';

class GlowingCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isRecording;

  const GlowingCircleButton({
    super.key,
    required this.onTap,
    required this.isRecording,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCircleButton(
      onTap: onTap,
      iconPath: 'assets/icons/mic-02.png',
      size: 65,
      // Change color based on recording state (e.g., darker blue when active)
      backgroundColor: isRecording ? AppColors.blueNormal : AppColors.blueNormal,
      // Add a shadow/glow effect when recording
      boxShadow: isRecording
          ? [
        BoxShadow(
          color: AppColors.blueNormal.withOpacity(0.6),
          spreadRadius: 8,
          blurRadius: 15,
          offset: const Offset(0, 0),
        ),
      ]
          : null,
    );
  }
}
