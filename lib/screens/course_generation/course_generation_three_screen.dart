import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';

import '../../constants/custom_button.dart';
import '../../constants/custom_progress_bar.dart';
import 'course_generation_four_screen.dart';

class CourseGenerationThreeScreen extends StatefulWidget {
  const CourseGenerationThreeScreen({super.key});

  @override
  State<CourseGenerationThreeScreen> createState() => _CourseGenerationThreeScreenState();
}

class _CourseGenerationThreeScreenState extends State<CourseGenerationThreeScreen> {
  // Placeholder for progress (0.0 to 1.0)
  final double _progress = 0.30; // Progress for screen 3/7
  int _lessonCount = 5;

  void _handleNext() {
    print('Next button tapped. Lesson count: $_lessonCount. Navigating to CourseGenerationFourScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationFourScreen()),
    );
  }

  void _incrementLessonCount() {
    setState(() {
      _lessonCount++;
    });
  }

  void _decrementLessonCount() {
    setState(() {
      if (_lessonCount > 1) {
        _lessonCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: CustomProgressBar(
              progress: _progress,
              height: 8.0,
              gradientColors: const [AppColors.blueNormal, AppColors.violetNormal],
            ),
          ),
          const SizedBox(height: 60),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Loopy Image
                  Center(
                    child: Image.asset(
                      'assets/images/image 37.png', // Placeholder for counting Loopy
                      width: 150,
                      height: 180,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Question: Number of lessons
                  Center(
                    child: Text(
                      'How many lessons do you require for this course?',
                      style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Lesson Counter Widget
                  Center(
                    child: Container(
                      width: 250,
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.blueLightHover,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.blueNormal, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Decrement Button
                          IconButton(
                            onPressed: _decrementLessonCount,
                            icon: const Icon(Icons.remove, color: AppColors.blueDarkActive, size: 30),
                            color: AppColors.blueDarkActive,
                          ),

                          // Count Display
                          Text(
                            '$_lessonCount',
                            style: AppFonts.H1.copyWith(color: AppColors.blueDarkActive, fontWeight: FontWeight.bold),
                          ),

                          // Increment Button
                          IconButton(
                            onPressed: _incrementLessonCount,
                            icon: const Icon(Icons.add, color: AppColors.blueDarkActive, size: 30),
                            color: AppColors.blueDarkActive,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 200),
                ],
              ),
            ),
          ),

          // Bottom Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Expanded(
              child: CustomButton(
                text: 'Next!',
                onPressed: _handleNext,
                style: ButtonStyle.blueDark, // Assuming a strong blue style
                height: 40,
                width: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}