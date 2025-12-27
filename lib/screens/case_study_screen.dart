import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class CaseStudyScreen extends StatelessWidget {
  const CaseStudyScreen({super.key});

  void _handlePrevious() {
    print('Previous button tapped');
  }

  void _handleNextLesson() {
    print('Next Lesson button tapped');
  }

  // Widget for the main narrative card (Dark Blue background, White text)
  Widget _buildCaseStudyCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover, // Dark blue background
        borderRadius: BorderRadius.circular(12),
        // Optional subtle shadow consistent with other cards if needed
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Case Study Name
          Text(
            'Case Study Name Xyz',
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker), // White title
          ),
          const SizedBox(height: 12),

          // Main Case Study Content
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vel nunc vel lorem aliquam consequat. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium. Curabitur fringilla, metus ac posuere lacinia, tortor justo gravida ligula, sit amet malesuada elit mi et purus. Donec nec velit ac eros dictum ullamcorper vel non enim. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vel nunc vel lorem aliquam consequat. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium. Curabitur fringilla, metus ac posuere lacinia, tortor justo gravida ligula, sit amet malesuada elit mi et purus. Donec nec velit ac eros dictum ullamcorper vel non enim.',
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker), // Off-white body text
          ),
        ],
      ),
    );
  }

  // Widget for the Key Questions and Objectives card (Light background)
  Widget _buildDetailsCard({
    required List<String> questions,
    required List<String> objectives,
  }) {
    // Helper to build list items
    Widget buildList(List<String> items, Color color) {
      return Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 4.0),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("• ", style: AppFonts.B1.copyWith(color: color, fontWeight: FontWeight.bold)),
                Expanded(
                  child: Text(
                    item,
                    style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Key Questions Section
          Text(
            'Key Questions',
            style: AppFonts.H3.copyWith(color: AppColors.blueNormal),
          ),
          const SizedBox(height: 8),
          buildList(questions, AppColors.blueNormal),

          const SizedBox(height: 20),

          // Learning Objectives Section

          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.greyLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Learning Objectives',
                  style: AppFonts.H3.copyWith(color: AppColors.redNormal),
                ),
                const SizedBox(height: 8),
                buildList(objectives, AppColors.redNormal),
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
    final ButtonStyle previousStyle = ButtonStyle.blueLight;
    final ButtonStyle nextStyle = ButtonStyle.blueDark;

    // Mock Data
    const List<String> keyQuestions = [
      'topic detail',
      'topic detail',
    ];
    const List<String> learningObjectives = [
      'Key concepts 1',
      'Key concepts 2',
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Case Studies', // Screen title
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
                  // 1. Case Study Title Header
                  Padding(
                    padding: const EdgeInsets.only(left: 4.0, bottom: 13.0, top: 10),
                    child: Text(
                      'HR Interview Case Study',
                      style: AppFonts.H3.copyWith(color: AppColors.blueNormalActive),
                    ),
                  ),

                  // 2. Main Narrative Card
                  _buildCaseStudyCard(),

                  // 3. Details Card (Questions & Objectives)
                  _buildDetailsCard(
                    questions: keyQuestions,
                    objectives: learningObjectives,
                  ),
                  SizedBox(height: 10,)

                ],
              ),
            ),
          ),

          // --- FIXED BOTTOM SECTION ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),

            child: Column(
              children: [
                // Progress Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Progress', style: AppFonts.B1.copyWith(color: AppColors.greyDark)),
                    Text('${(currentProgress * 100).toInt()}%', style: AppFonts.B1.copyWith(color: AppColors.greyDark)),
                  ],
                ),
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: currentProgress,
                  backgroundColor: AppColors.greyLight,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.blueNormal),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 16),

                // Navigation Buttons
                Row(
                  children: [
                    // Previous Button
                    Expanded(
                      child: CustomButton(
                        text: 'Previous',
                        onPressed: _handlePrevious,
                        style: previousStyle,
                        leadingIcon: Image.asset(
                          'assets/icons/Icons-arrow-left.png',
                          width: 24,
                          height: 24,
                          color: AppColors.blueDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 30),
                    // Next Lesson Button
                    Expanded(
                      child: CustomButton(
                        text: 'Next Lesson',
                        onPressed: _handleNextLesson,
                        style: nextStyle,
                        trailingIcon: Image.asset(
                          'assets/icons/Icons-arrow-right.png',
                          width: 24,
                          height: 24,
                          color: AppColors.greyDarker,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's Tip: What was the key factor in their success?",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}