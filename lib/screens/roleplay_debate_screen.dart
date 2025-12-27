import 'package:flutter/material.dart' hide ButtonStyle;
import 'dart:async'; // Needed for Timer and Duration
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class RoleplayDebateScreen extends StatefulWidget {
  const RoleplayDebateScreen({super.key});

  @override
  State<RoleplayDebateScreen> createState() => _RoleplayDebateScreenState();
}

class _RoleplayDebateScreenState extends State<RoleplayDebateScreen> {
  // Debate time limit: 60 seconds (as an example, matching the spirit of the design)
  static const int _initialSeconds = 60;
  int _remainingSeconds = _initialSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is removed
    super.dispose();
  }

  void _startTimer() {
    // Start the countdown timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _timer?.cancel();
        _handleTimeUp(); // Handle logic when time runs out
      }
    });
  }

  void _handleTimeUp() {
    print("Time is up! Debate response submitted automatically or locked.");
    // Add logic here to submit the response, lock the text field, or show a notification.
  }

  void _handleSubmit() {
    _timer?.cancel(); // Stop the timer when the user submits
    print('Submit button tapped for debate response');
    // Proceed to the next step
  }

  // Helper to format remaining time as M:SS
  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(1, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  // Widget for the timer badge
  Widget _buildTimerBadge() {
    final String timeString = _formatTime(_remainingSeconds);
    final bool isCritical = _remainingSeconds < 10;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        // Changes color to red when time is critical
        color: isCritical ? AppColors.redNormal : AppColors.redLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Remaining $timeString',
        style: AppFonts.Label.copyWith(
          color: isCritical ? Colors.white : AppColors.redNormal,
        ),
      ),
    );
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
          hintText: 'Type a rebuttal',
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
      appBar: CustomAppBar(
        title: 'Roleplay Debate',
        // INTEGRATE THE TIMER BADGE INTO THE APP BAR'S ACTIONS
        actions: [_buildTimerBadge(), const SizedBox(width: 16)],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 16, bottom: 80),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32.0),
                        child: Text(
                          'UN Debate on Climate Change',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.blueNormalActive,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Loopy with Question Mark (Centered)
                      Center(
                        child: Image.asset(
                          'assets/images/image 152.png', // Placeholder image
                          width: 200,
                          fit: BoxFit.contain,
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
                            'assets/images/image 39.png', // Placeholder image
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
                            color: AppColors.greyDarker, // Ensure contrast on dark button
                          ),
                          width: 120,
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