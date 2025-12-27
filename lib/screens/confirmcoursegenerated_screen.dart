import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class ConfirmationCourseGeneratedScreen extends StatelessWidget {
  const ConfirmationCourseGeneratedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 250,
              left: 0,
              right: 0,
              child: Image.asset(
                'assets/images/Rectangle 3.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),

            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  Container(
                    width: 329,
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Your course is generated!',
                          style: AppFonts.Sub1.copyWith(color: AppColors.blueDark),
                          textAlign: TextAlign.center, // Center aligned
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Get ready to start learning. We\'ll guide you step by step on your journey.',
                          style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                          textAlign: TextAlign.center, // Center aligned
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                  Container(
                    width: double.infinity,
                    height: 348,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 43,
                          bottom: 0,
                          child: Image.asset(
                            'assets/images/image 47.png',
                            width: 296,
                            height: 348,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                  Container(
                    width: 329,
                    height: 40,
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    child: CustomButton(
                      text: 'Continue',
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.continuelearning);
                      },
                      style: ButtonStyle(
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
                    ),
                  ),

                  const SizedBox(height: 60), // Reduced bottom spacing
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}