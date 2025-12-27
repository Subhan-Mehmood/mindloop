import 'package:flutter/material.dart' hide ButtonStyle; // Hide ButtonStyle to use custom enum
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart'; // Assuming path to CustomButton
import 'package:mindloop_ai/constants/custom_progress_bar.dart'; // Assuming path to CustomProgressBar

import 'course_generation_two_screen.dart';

class CourseGenerationOneScreen extends StatefulWidget {
  const CourseGenerationOneScreen({super.key});

  @override
  State<CourseGenerationOneScreen> createState() => _CourseGenerationOneScreenState();
}

class _CourseGenerationOneScreenState extends State<CourseGenerationOneScreen> {
  // Placeholder for progress (0.0 to 1.0)
  final double _progress = 0.3; // Start at 0% for the first screen

  void _handleLetsGo() {
    print('Lets Go! button tapped. Navigating to CourseGenerationTwoScreen');
    // TODO: Ensure CourseGenerationTwoScreen is imported/defined correctly
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationTwoScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top Progress Bar with Gradient

          const SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: CustomProgressBar(
              progress: _progress,
              height: 8.0,
              gradientColors: const [AppColors.blueNormal, AppColors.violetNormal],
            ),
          ),
          const SizedBox(height: 65),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 50), // Spacing from top

                  // Loopy Image
                  Image.asset(
                    'assets/images/image 37.png', // Loopy asset
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 60),

                  // Main Title/Instruction
                  Text(
                    'Create New Course With Loopy',
                    style: AppFonts.H2.copyWith(color: AppColors.greyDarker),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 100), // Spacing before button
                ],
              ),
            ),
          ),

          // Bottom Custom Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: CustomButton(
              text: 'Lets Go!',
              onPressed: _handleLetsGo,
              style: ButtonStyle.blueDark, // Use your custom style
              height: 40,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}