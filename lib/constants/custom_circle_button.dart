// inside custom_circle_button.dart

import 'package:flutter/material.dart';

import 'app_colors.dart';

class CustomCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final String iconPath;
  final double size;
  final Color backgroundColor;
  final Color iconColor;
  final double iconSize;
  // ADDED THIS PROPERTY:
  final List<BoxShadow>? boxShadow;

  const CustomCircleButton({
    super.key,
    required this.onTap,
    required this.iconPath,
    this.size = 65.0,
    this.backgroundColor = AppColors.blueNormal,
    this.iconColor = Colors.white,
    this.iconSize = 36.0,
    // ADDED THIS TO CONSTRUCTOR:
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
          // APPLY THE SHADOWS HERE:
          boxShadow: boxShadow,
        ),
        child: Center(
          child: Image.asset(
            iconPath,
            width: iconSize,
            height: iconSize,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}