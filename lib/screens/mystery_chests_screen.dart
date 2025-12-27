import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';

class MysteryChestsScreen extends StatelessWidget {
  const MysteryChestsScreen({super.key});

  // Widget for the main content block (Chest and message)
  Widget _buildContent({
    required String chestAssetPath,
    required String backgroundAssetPath, // New parameter for background image
  }) {
    // Mock Data
    const int requiredLessons = 3;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            // Mystery Chest Image with Background

            SizedBox(height: 80,),
            Stack(
              alignment: Alignment.center,
              children: [
                // 1. Background Image
                // This will be behind the chest, so it's placed first
                Image.asset(
                  backgroundAssetPath,
                  fit: BoxFit.contain, // Use contain to fit within available space
                  width: double.infinity, // Adjust width as needed to fit the chest naturally
                ),
                // 2. Mystery Chest Image (on top)
                Image.asset(
                  chestAssetPath,
                  width: 300, // Size of the chest
                  fit: BoxFit.contain,
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Unlock Message
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Complete $requiredLessons more lessons to unlock this chest!',
                style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Placeholder assets
    const String chestAsset = 'assets/images/mystery_chest.png'; // Your chest image
    const String backgroundAsset = 'assets/images/Rectangle 3.png'; // Your background image

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Quests', // Title based on the design screenshot
      ),
      body: Stack(
        children: [
          // Background of the entire screen (can be a color or another image)
          Container(
            color: Colors.white, // Default white background
          ),

          // --- Main Content Area (Chest, Background, Message) ---
          _buildContent(
            chestAssetPath: chestAsset,
            backgroundAssetPath: backgroundAsset,
          ),

          // --- Fixed Bottom Tip Banner ---
          const Align(
            alignment: Alignment.bottomCenter,
            child: BottomTipBanner(
              tipText: "Loopy's says: To earn more xp points open mystery chests earned from missions",
              iconAssetPath: 'assets/images/loopy_icon.png',
            ),
          ),
        ],
      ),
    );
  }
}