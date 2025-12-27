import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
// Import the file containing CustomButton and ButtonStyle
import '../constants/custom_button.dart';

class SpeechToTextLearningScreen extends StatelessWidget {
  const SpeechToTextLearningScreen({super.key});

  void _handlePlay() {
    // TODO: Implement logic to play the audio file for the phrase
    print('Playing audio for the speech-to-text challenge');
  }

  void _handlePrevious() {
    print('Previous button tapped');
  }

  void _handleSubmit() {
    print('Submit button tapped');
  }

  @override
  Widget build(BuildContext context) {
    // Define the styles for clarity
    final ButtonStyle previousStyle = ButtonStyle.blueLight;
    // NOTE: Your CustomButton's blueDark style uses greyDark as textColor.
    // If you want pure white text, you might need to adjust the ButtonStyle definition.
    final ButtonStyle submitStyle = ButtonStyle.blueDark;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Speech to Text', // Screen title from the design
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // Loopy Image and Play Button Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Inverted Loopy Image
                      Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationY(3.1416), // 180 degrees rotation on Y-axis (PI radians)
                        child: Image.asset(
                          'assets/images/image 39.png',
                          width: 140,
                          height: 140,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(width: 30),

                      // Play Button using CustomButton with your play icon
                      CustomButton(
                        text: 'Play',
                        onPressed: _handlePlay,
                        style: ButtonStyle.violetDark, // Using violet
                        trailingIcon: Image.asset(
                          'assets/icons/play.png',
                          width: 20,
                          height: 20,
                          color: AppColors.greyLight, // Color for the icon inside the violet button
                        ),
                        // width and height are handled by the constraints of the Row/Expanded,
                        // but setting the fixed values here ensures the button size is always 93x40
                        width: 93,
                        height: 40,
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Text Input Area
                  Container(
                    height: 160, // Fixed height for the text area
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.greyLight, // Light background for input area
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      decoration: InputDecoration.collapsed(
                        hintText: 'write down your answer',
                        hintStyle: AppFonts.B1.copyWith(color: AppColors.greyNormal), // Added hint style
                      ),
                      maxLines: null, // Allows multiline input
                      style: AppFonts.B1.copyWith(color: AppColors.greyDarker), // Added text style
                    ),
                  ),

                  // Flexible spacing to push content up if screen is tall
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // --- Action Buttons (Bottom Bar) ---
          Padding(
            padding: const EdgeInsets.only(left: 23, right: 23, bottom: 23),
            child: Row(
              children: [
                // Previous Button (blueLight style)
                Expanded(
                  child: CustomButton(
                    text: 'Previous',
                    onPressed: _handlePrevious,
                    style: previousStyle,
                    leadingIcon: Image.asset(
                      'assets/icons/Icons-arrow-left-02.png',
                      width: 20,
                      height: 20,
                      color: AppColors.blueDarker, // Match the text color (blueLight textColor)
                    ),
                    height: 40,
                    // width: 160 is overridden by Expanded, so removing width property is cleaner
                  ),
                ),

                const SizedBox(width: 50), // Replaced Spacer with fixed spacing for control

                // Submit Button (blueDark style)
                Expanded(
                  child: CustomButton(
                    text: 'Submit',
                    onPressed: _handleSubmit,
                    style: submitStyle,
                    trailingIcon: Image.asset(
                      'assets/icons/Icons-arrow-right.png',
                      width: 20,
                      height: 20,
                      color: AppColors.greyDarker, // Match the text color (blueDark textColor)
                    ),
                    height: 40,
                    // width: 160 is overridden by Expanded, so removing width property is cleaner
                  ),
                ),
              ],
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's Hint: Speak into the mic to start the practice!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}

