import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class StoryModeScreen extends StatelessWidget {
  const StoryModeScreen({super.key});

  void _handlePath1() {
    print('Path 1 button tapped');
    // Logic to proceed down Path 1
  }

  void _handlePath2() {
    print('Path 2 button tapped');
    // Logic to proceed down Path 2
  }

  // Widget to display the main story narrative
  Widget _buildStoryNarrative({required String storyName, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Story Name Header
          Text(
            storyName,
            style: AppFonts.H3.copyWith(color: AppColors.blueNormalActive),
          ),
          const SizedBox(height: 12),

          // Story Content
          Text(
            content,
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 10),

          // Loopy Image (Emotional Reaction)
          Center(
            child: Image.asset(
              'assets/images/image 46.png', // Placeholder for the distressed Loopy asset
              width: 100,
              height: 130,
              fit: BoxFit.fitHeight,
            ),
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data
    const String storyName = 'Story Name';
    const String storyContent = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.';

    // Assuming both Path buttons use the standard blue dark style for strong action
    final ButtonStyle pathStyle = ButtonStyle.blueDark;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Story Mode', // Screen title
      ),
      body: Column(
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 20, bottom: 0, left: 12, right: 12),
              child: _buildStoryNarrative(
                storyName: storyName,
                content: storyContent,
              ),
            ),
          ),

          // --- FIXED BOTTOM BUTTONS ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
             // Ensures the button area is clearly visible
            child: Column(
              children: [
                // Path 1 Button
                CustomButton(
                  text: 'Path 1',
                  onPressed: _handlePath1,
                  style: pathStyle,
                  height: 40,
                  width: 329,
                ),
                const SizedBox(height: 12),

                // Path 2 Button
                CustomButton(
                  text: 'Path 2',
                  onPressed: _handlePath2,
                  style: pathStyle,
                  height: 40,
                  width: 329,
                ),
              ],
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's hint: your choice determines your future...",
            iconAssetPath: 'assets/images/loopy_icon.png', // Using the existing icon path
          ),
        ],
      ),
    );
  }
}