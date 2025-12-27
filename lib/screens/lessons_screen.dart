import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart'; // Import your CustomButton

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key});

  void _handlePrevious() {
    print('Previous button tapped');
  }

  void _handleNextLesson() {
    print('Next Lesson button tapped');
  }

  void _handleBreakdownConcept() {
    print('Breakdown concept with Loopy button tapped');
  }

  // Widget for the main lesson content card
  Widget _buildLessonCard({
    required String heading,
    required String lessonContent,
    required String topicName,
    required List<String> topicDetails,
    required List<String> keyConcepts,
  }) {
    // Helper to build list items
    Widget buildBulletedList(List<String> items, {Color? color}) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("• ", style: AppFonts.B1.copyWith(color: AppColors.greyDarker, fontWeight: FontWeight.bold)),
              Expanded(
                child: Text(
                  item,
                  style: AppFonts.B1.copyWith(color: color ?? AppColors.greyDarker),
                ),
              ),
            ],
          ),
        )).toList(),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover, // Light blue background
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lesson Heading
          Text(
            heading,
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 8),
          Text(
            lessonContent,
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 8),
          // Topic Name Header
          Text(
            'Topic Name',
            style: AppFonts.Sub1.copyWith(color: AppColors.blueNormalActive),
          ),
          const SizedBox(height: 8),

          // Topic Details List
          buildBulletedList(topicDetails),
          const SizedBox(height: 20),

          // Key Concepts Header
          Container(

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Key concepts',
                  style: AppFonts.H3.copyWith(color: AppColors.redNormalActive),
                ),

                const SizedBox(height: 8),

                // Key Concepts List
                buildBulletedList(keyConcepts, color: AppColors.greyDarker),
              ],
            ),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    const double currentProgress = 0.34;

    // Mock Data
    const String lessonHeading = 'Lesson Heading';
    const String lessonContent = 'Lessons XYZ Lessons mdnsks Lessons skdfnklsd Lessons;lmdsvkndxc Lessons Lessons Lessons Lessons Lessons Lessons Lessons Lessons.';
    const List<String> topicDetails = [
      'topic detail',
      'topic detail',
      'topic detail',
    ];
    const List<String> keyConcepts = [
      'Key concepts 1',
      'Key concepts 2',
      'Key concepts 3',
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Lesson Name', // Screen title from the design
      ),
      body: Column(
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Lesson Content Card
                  _buildLessonCard(
                    heading: lessonHeading,
                    lessonContent: lessonContent,
                    topicName: 'Topic Name',
                    topicDetails: topicDetails,
                    keyConcepts: keyConcepts,
                  ),

                  // Space for fixed bottom section
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          // --- FIXED BOTTOM SECTION (Progress and Buttons) ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),

            child: Column(
              children: [
                // Progress Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Progress', style: AppFonts.B1.copyWith(color: AppColors.greyDarker)),
                    Text('${(currentProgress * 100).toInt()}%', style: AppFonts.B1.copyWith(color: AppColors.blueNormalActive)),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: currentProgress,
                  backgroundColor: AppColors.greyLight,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.blueNormal),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 20),

                // Navigation Buttons (Previous/Next) using CustomButton
                Row(
                  children: [
                    // Previous Button
                    Expanded(
                      child: CustomButton(
                        text: 'Previous',
                        onPressed: _handlePrevious,
                        style: ButtonStyle.blueLight,
                        leadingIcon: Image.asset(
                          'assets/icons/Icons-arrow-left.png',
                          width: 16,
                          height: 16,
                          color: AppColors.blueDark,
                        ),
                        height: 40,
                      ),
                    ),
                    const SizedBox(width: 32),
                    // Next Lesson Button
                    Expanded(
                      child: CustomButton(
                        text: 'Next Lesson',
                        onPressed: _handleNextLesson,
                        style: ButtonStyle.blueDark,
                        trailingIcon: Image.asset(
                          'assets/icons/Icons-arrow-right.png',
                          width: 16,
                          height: 16,
                          color: AppColors.greyDarker,
                        ),
                        height: 40,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.blueNormal,
                        AppColors.blueDark,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: _handleBreakdownConcept,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent, // Make button background transparent
                      shadowColor: Colors.transparent, // Remove shadow
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/image_109.png',
                          width: 24,
                          height: 24,// White icon to contrast with gradient
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Breakdown concept with Loopy',
                          style: AppFonts.B1.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}