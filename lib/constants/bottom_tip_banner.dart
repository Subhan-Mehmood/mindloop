import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';

class BottomTipBanner extends StatelessWidget {
  final String tipText;
  final String iconAssetPath;

  const BottomTipBanner({
    super.key,
    required this.tipText,
    this.iconAssetPath = 'assets/images/image_109.png', // Default path
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 68,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: AppColors.blueDarker),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            child: Image(image: AssetImage('assets/images/image_109.png')),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tipText,
              style: AppFonts.Label.copyWith(color: AppColors.blueLight),
            ),
          ),
        ],
      ),
    );
  }
}
