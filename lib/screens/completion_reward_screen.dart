import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class CompletionRewardScreen extends StatelessWidget {
  const CompletionRewardScreen({super.key});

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
              left: 50,
              top: 140,
              child: Image.asset(
                'assets/images/image 47.png',
                width: 296,
                height: 348,
                fit: BoxFit.contain,
              ),
            ),
            SingleChildScrollView(
              child: Container(
                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(height: 520), // Space for images above
                    Center(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Centered stat cards
                            Container(
                              width:
                                  200, // Fixed width to center the cards properly
                              child: _buildStatsCards(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                    Center(
                      child: Container(
                        width: 329,
                        height: 40,
                        child: CustomButton(
                          text: 'Earn Rewards',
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

  Widget _buildStatsCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // Center the row
      children: [
        _StatCard(
          count: '12',
          title: 'Total XPs',
          iconPath: 'assets/images/xp.png',
          countColor: AppColors.yellowDarkActive,
          titleColor: AppColors.greyDarker,
          color: AppColors.yellowLightActive,
        ),
        const SizedBox(width: 16), // Increased spacing between cards
        _StatCard(
          count: '12',
          title: 'Diamond',
          iconPath: 'assets/images/diamond.png',
          countColor: AppColors.blueDarkActive,
          titleColor: AppColors.blueDarker,
          color: AppColors.blueLightActive,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String count;
  final String title;
  final String iconPath;
  final Color color;
  final Color countColor;
  final Color titleColor;

  const _StatCard({
    required this.count,
    required this.title,
    required this.iconPath,
    required this.color,
    required this.countColor,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 76,
          height: 74,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(count, style: AppFonts.H2.copyWith(color: countColor)),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: AppFonts.Label.copyWith(color: titleColor),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -20,
          left: -12,
          child: Container(
            width: 42,
            height: 42,
            child: Center(child: Image.asset(iconPath, width: 42, height: 42)),
          ),
        ),
      ],
    );
  }
}
