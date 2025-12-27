import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
// Import the file containing CustomButton and ButtonStyle
import '../constants/custom_button.dart';

class RoleplayInterviewScreen extends StatelessWidget {
  const RoleplayInterviewScreen({super.key});

  void _handleSubmit() {
    print('Submit button tapped for interview response');
  }

  // Reusable widget for the question chat bubble
  Widget _buildQuestionBubble(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: AppFonts.B1.copyWith(
          color: AppColors.greyDarker,
        ),
      ),
    );
  }

  // Reusable widget for the user's response text area
  Widget _buildResponseArea() {
    return Container(
      height: 140, // Height for detailed response
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 32),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyLight, // Light background for input area
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration.collapsed(
          hintText: 'Type a detailed response...',
          hintStyle: AppFonts.B1.copyWith(color: AppColors.greyNormal),
        ),
        maxLines: null, // Allows multiline input
        style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ButtonStyle submitStyle = ButtonStyle.blueDark;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Roleplay Interview', // Screen title
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 16, bottom: 80), // Padding to ensure content doesn't hide behind the bottom buttons/loopy
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5,),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32.0),
                        child: Text(
                          'HR Interview Roleplay',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.blueNormalActive,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Loopy with Question Mark (Centered)
                      Center(
                        child: Stack(
                          alignment: Alignment.topRight,
                          children: [
                            Image.asset(
                              'assets/images/image 152.png',
                              width: 200,
                              fit: BoxFit.contain,
                            ),

                          ],
                        ),
                      ),

                      // Interviewer's Question Bubble
                      _buildQuestionBubble(
                        "Can you tell me a time when you had to overcome a significant challenge in the team as a lead?",
                      ),
                      const SizedBox(height: 16),

                      // User Response Text Area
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
                    padding: const EdgeInsets.only(left: 32, right: 32, bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Inverted Loopy Character (Bottom Left)
                        Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(3.1416), // 180 degrees rotation on Y-axis
                          child: Image.asset(
                            'assets/images/image 39.png',
                            width: 80,
                            height: 80,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const Spacer(),

                        // Submit Button (Bottom Right)
                        CustomButton(
                          text: 'Submit',
                          onPressed: _handleSubmit,
                          style: submitStyle,
                          trailingIcon: Image.asset(
                            'assets/icons/Icons-arrow-right.png',
                            width: 20,
                            height: 20,
                            color: AppColors.greyDarker, // Match blueDark text color
                          ),
                          width: 120, // Specific width for the submit button
                          height: 40,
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
            tipText: "Loopy's Hint: Remember to use a STAR method for behavioral questions.",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}