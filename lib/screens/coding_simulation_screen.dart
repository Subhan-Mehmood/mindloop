import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_icon_button.dart'; // Import the custom icon button

class CodingSimulationsScreen extends StatelessWidget {
  const CodingSimulationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'CodingSimulations'),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10,),
                  // Header with Python Editor title and icon button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Python Editor:',
                        style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                      ),
                      CustomIconButton(
                        onPressed: () {
                          // TODO: Implement icon button action (e.g., run code, settings)
                        },
                        style: ButtonStyle.blueDark,
                        icon: const Icon(Icons.play_arrow), // Or use a custom icon image
                        tooltip: 'Run Code',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Code Editor Box
                  Container(
                    width: double.infinity,
                    height: 150, // Same size for both boxes
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.blueDarker, // Blue dark background
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.blueNormal, width: 1),
                    ),
                    child: Text(
                      'print("Hello World")',
                      style: AppFonts.B1.copyWith(
                        color: AppColors.blueLight, // Blue light text color
                        fontFamily: 'Monospace',
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Output Section with icon button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Output',
                        style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                      ),
                      CustomIconButton(
                        onPressed: () {
                          // TODO: Implement icon button action (e.g., copy output, clear)
                        },
                        style: ButtonStyle.blueLight,
                        icon: const Icon(Icons.content_copy), // Or use a custom icon image
                        tooltip: 'Copy Output',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Output Box
                  Container(
                    width: double.infinity,
                    height: 150, // Same size for both boxes
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.blueDarker, // Blue dark background
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.blueNormal, width: 1),
                    ),
                    child: Text(
                      'Hello World',
                      style: AppFonts.B1.copyWith(
                        color: AppColors.blueLight, // Blue light text color
                        fontFamily: 'Monospace',
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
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
                    onPressed: () {
                      // TODO: Implement previous action
                    },
                    style: ButtonStyle.blueLight,
                    height: 40,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Next',
                    onPressed: () {
                      // TODO: Implement next action
                    },
                    style: ButtonStyle.blueDark,
                    height: 40,
                  ),
                ),
              ],
            ),
          ),
          // Bottom tip banner
          const BottomTipBanner(
            tipText:
            'physics is used to create a lot of amazing structures around us!',
            iconAssetPath: 'assets/images/image_109.png',
          ),
        ],
      ),
    );
  }
}