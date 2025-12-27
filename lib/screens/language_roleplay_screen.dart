import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';

class LanguageRolePlayScreen extends StatelessWidget {
  const LanguageRolePlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- REPLACED APP BAR CONTAINER WITH CUSTOM APP BAR ---
      appBar: const CustomAppBar(title: 'Language RolePlay'),
      // The rest of the screen content goes into the body
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Character message bubble
                      Container(
                        width: 199,
                        // Note: top margin needs adjustment since CustomAppBar is in 'appBar' now
                        margin: const EdgeInsets.only(left: 150, top: 57),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.blueLightActive,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Ut enim ad minim veniam, quis nostrud ...',
                          style: AppFonts.B1.copyWith(
                            color: AppColors.greyDarker,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Input section Container
                      Container(
                        width: 357,
                        height: 229,
                        margin: const EdgeInsets.symmetric(horizontal: 18),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.greyLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Say something or choose quick replies:',
                              style: AppFonts.Sub1.copyWith(
                                color: AppColors.greyNormal,
                              ),
                            ),
                            const Spacer(),
                            // Quick Reply Buttons
                            Row(
                              children: [
                                _buildQuickReplyButton('Reply 1'),
                                const SizedBox(width: 8),
                                _buildQuickReplyButton('Reply 2'),
                                const SizedBox(width: 8),
                                _buildQuickReplyButton('Reply 3'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Loopy Image positioned absolutely within the Stack
                Positioned(
                  left: 25,
                  // Adjusted top position: 214 (original) - 93 (appbar height) = 121
                  top: 121,
                  child: Image.asset(
                    'assets/images/image 37.png',
                    width: 145,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
          // Navigation buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Previous',
                    onPressed: () {},
                    style: ButtonStyle.blueLight,
                    height: 40,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Next',
                    onPressed: () {},
                    style: ButtonStyle.blueDark,
                    height: 40,
                  ),
                ),
              ],
            ),
          ),
          // Bottom tip banner (reusable widget)
          const BottomTipBanner(
            tipText:
                'physics is used to create a lot of amazing structures around us!',
          ),
        ],
      ),
    );
  }

  // Extracted function for the quick reply button to keep the build method clean
  Widget _buildQuickReplyButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.blueNormal, width: 1),
      ),
      child: Text(
        text,
        style: AppFonts.Label.copyWith(color: AppColors.blueDarker),
      ),
    );
  }
}
