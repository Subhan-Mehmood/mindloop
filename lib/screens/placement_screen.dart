import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class PlacementScreen extends StatelessWidget {
  const PlacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(right: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 95),
              Padding(
                padding: const EdgeInsets.only(left: 32),
                child: Container(
                  width: double.infinity,
                  child: Text(
                    'Loopy\nhas a few questions',
                    style: AppFonts.H1.copyWith(color: AppColors.blueDark),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 70),

              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomButton(
                      text: 'Lets Go!',
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.placement_question);
                      },
                      width: 121,
                      height: 40,
                      style: ButtonStyle (
                        backgroundColor: AppColors.blueNormal,
                        hoverBackgroundColor: AppColors.blueNormal,
                        disabledBackgroundColor: AppColors.blueNormal,
                        borderColor: AppColors.blueNormalActive,
                        hoverBorderColor: AppColors.blueNormalActive,
                        disabledBorderColor: AppColors.blueNormalActive,
                        textColor: AppColors.greyDarker,
                        hoverTextColor: AppColors.greyDarker,
                        disabledTextColor: AppColors.greyDarker,
                      ),
                      trailingIcon: Image.asset(
                        'assets/icons/Icons-arrow-right.png',
                        width: 24,
                        height: 24,
                        color: AppColors.greyDarker,
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      text: 'Skip',
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.placement_question);
                      },
                      width: 88,
                      height: 40,
                      style: ButtonStyle (
                        backgroundColor: AppColors.blueLight,
                        hoverBackgroundColor: AppColors.blueLight,
                        disabledBackgroundColor: AppColors.blueLight,
                        borderColor: AppColors.blueNormal,
                        hoverBorderColor: AppColors.blueNormal,
                        disabledBorderColor: AppColors.blueNormal,
                        textColor: AppColors.blueDark,
                        hoverTextColor: AppColors.blueDark,
                        disabledTextColor: AppColors.blueDark,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                'assets/images/image 41.png',
                width: 437,
                height: 521,
                fit: BoxFit.contain,
                alignment: Alignment.centerLeft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}