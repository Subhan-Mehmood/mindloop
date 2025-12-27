import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class TeachBackModeScreen extends StatelessWidget {
  const TeachBackModeScreen({super.key});

  void _handleSubmit() {
    print('Submit button tapped for teach-back response');
  }

  // Reusable widget for the user's detailed response text area
  Widget _buildResponseArea() {
    return Container(
      height: 250, // Taller height for a detailed explanation
      width: double.infinity,
      // Margin to align with the main content padding (32px on the sides)
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration.collapsed(
          hintText: 'Type a detailed response...',
          hintStyle: AppFonts.B1.copyWith(color: AppColors.greyNormal),
        ),
        maxLines: null,
        style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
      ),
    );
  }

  // Widget to display the topic title and content (replacing TeachBackCard)
  Widget _buildTopicSection({required String title, required String content}) {
    return Container(
      width: double.infinity,
      // Use 16px horizontal padding to match the SingleChildScrollView padding
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Topic Title (e.g., Quantum Physics)
          Text(
            title,
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 4),

          // Topic Content/Snippet
          Text(
            content,
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final ButtonStyle submitStyle = ButtonStyle.blueDark;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Teach Back Mode', // Screen title
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  // Padding adjusted to fit the card width and keep button visible
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 80),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Topic Section (Built-in, replacing the card widget)

                      SizedBox(height: 10,),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          'Teach Loopy:',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.blueNormalActive,
                          ),
                        ),
                      ),
                      SizedBox(height: 15,),
                      _buildTopicSection(
                        title: 'Quantum Physics',
                        content: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                      ),

                      // 2. Response Text Area
                      _buildResponseArea(),
                    ],
                  ),
                ),

                // --- FIXED BOTTOM CONTENT (Loopy and Submit Button) ---
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 32, bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Loopy Character with Question Mark (Bottom Left)
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Image.asset(
                              'assets/images/image 152.png', // Loopy base asset
                              width: 150,
                              fit: BoxFit.contain,
                            ),
    ],
                        ),

                        const Spacer(),

                        // Submit Button (Bottom Right)
                        Container(
                        padding: const EdgeInsets.only(bottom: 0),
                          child: CustomButton(

                            text: 'Submit',
                            onPressed: _handleSubmit,
                            style: submitStyle,
                            trailingIcon: Image.asset(
                              'assets/icons/Icons-arrow-right.png',
                              width: 20,
                              height: 20,
                              color: AppColors.greyDarker, // Icon color for dark button
                            ),
                            width: 120,
                            height: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's Hint: Explaining the concept in your own words helps solidify concepts!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}