import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

class CustomProgressBar extends StatelessWidget {
  final double progress;
  final double height;
  final List<Color> gradientColors;

  const CustomProgressBar({
    required this.progress,
    this.height = 8.0,
    this.gradientColors = const [AppColors.blueNormal, AppColors.violetNormal],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              'Progress',
              style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            Text(
              '$progress %',
              style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        SizedBox(height: 5,),
        Container(
          height: height,
          width: double.infinity, // Background track color
          alignment: Alignment.centerLeft,

          decoration: BoxDecoration(
            color: AppColors.greyLight,
            borderRadius: BorderRadius.circular(5),
          ),
          child: FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}