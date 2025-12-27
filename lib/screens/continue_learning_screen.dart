import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class ContinueLearningScreen extends StatelessWidget {
  const ContinueLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Image.asset(
                'assets/images/Rectangle 3.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            Positioned(
              left: 60,
              top: 140, // Adjusted position
              child: Image.asset(
                'assets/images/image 42.png',
                width: 296,
                height: 348,
                fit: BoxFit.contain,
              ),
            ),

            // Content
            SingleChildScrollView(
              child: Container(
                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(height: 520), // Space for images above

                    // Text container - centered properly
                    Center(
                      child: Container(
                        width: 329,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Get right back into learning',
                              style: AppFonts.Sub1.copyWith(color: AppColors.blueDark),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Jump back in and continue your learning journey, your next lesson is waiting for you to explore and enjoy!',
                              style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 60),

                    // Continue button - centered properly
                    Center(
                      child: Container(
                        width: 329,
                        height: 40,
                        child: CustomButton(
                          text: 'Continue Learning',
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.home);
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
                    ),

                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}