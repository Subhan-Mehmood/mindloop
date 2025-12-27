import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class RealLifeSimulationScreen extends StatefulWidget {
  const RealLifeSimulationScreen({super.key});

  @override
  State<RealLifeSimulationScreen> createState() => _RealLifeSimulationScreenState();
}

class _RealLifeSimulationScreenState extends State<RealLifeSimulationScreen> {
  // State to manage the selected radio button answer
  String? _selectedAnswer;

  void _handlePrevious() {
    print('Previous button tapped');
  }

  void _handleNextLesson() {
    print('Next Lesson button tapped. Selected answer: $_selectedAnswer');
    // Implement navigation or submission logic here
  }

  // Widget to display a section title
  Widget _buildSectionTitle(String title, {Color color = AppColors.greyDarker}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Text(
        title,
        style: AppFonts.Sub1.copyWith(color: color),
      ),
    );
  }

  // Widget for the main Case Study narrative and situation
  Widget _buildCaseStudyContent({
    required String title,
    required String narrative,
    required List<String> situationPoints,
  }) {
    // Helper to build list items
    Widget buildBulletedList(List<String> items) {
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
                  style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                ),
              ),
            ],
          ),
        )).toList(),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover, // Assuming a white card background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Case Study Name
          Text(
            title,
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 8),

          // Narrative Content
          Text(
            narrative,
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 16),

          // Current Situation Header
          _buildSectionTitle('Current Situation', color: AppColors.greyDarker),

          // Current Situation Bullet Points
          buildBulletedList(situationPoints),
        ],
      ),
    );
  }

  // Widget for a single Answer Option with a Radio Button
  Widget _buildAnswerOption(String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white, // Light background for options
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _selectedAnswer == value ? AppColors.blueNormal : AppColors.greyLight,
          width: 2,
        ),
      ),
      child: RadioListTile<String>(
        title: Text(
          value,
          style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
        ),
        value: value,
        groupValue: _selectedAnswer,
        onChanged: (String? newValue) {
          setState(() {
            _selectedAnswer = newValue;
          });
        },
        dense: true,
        contentPadding: EdgeInsets.zero,
        activeColor: AppColors.blueNormal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double currentProgress = 0.34;
    final ButtonStyle previousStyle = ButtonStyle.blueLight;
    final ButtonStyle nextStyle = ButtonStyle.blueDark;

    // Mock Data
    const String caseTitle = 'Case Study Name Xyz';
    const String caseNarrative = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vel nunc vel lorem aliquam consequat. Donec nec velit ac eros dictum ullamcorper vel non enim.';
    const List<String> situationPoints = [
      'situation point 1',
      'situation point 2',
    ];
    const List<String> answerOptions = [
      'Answer option 1',
      'Answer option 2 that is much longer and wraps to two lines',
      'Answer option 3',
    ];

    return Scaffold(

      appBar: const CustomAppBar(
        title: 'Real Life Simulations', // Screen title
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
                  // 1. Header (e.g., Cash Flow Crisis)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, bottom: 10, top: 8),
                    child: Text(
                      'Cash Flow Crisis', // Context for the simulation
                      style: AppFonts.H3.copyWith(color: AppColors.blueNormalActive),
                    ),
                  ),

                  // 2. Case Study Card
                  _buildCaseStudyContent(
                    title: caseTitle,
                    narrative: caseNarrative,
                    situationPoints: situationPoints,
                  ),

                  SizedBox(height: 20,),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover, // Light background for options
                      borderRadius: BorderRadius.circular(12),

                    ),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 3. Action Prompt
                        _buildSectionTitle('What will you do?', color: AppColors.greyDarker),

                        // 4. Answer Options (Radio Buttons)
                        ...answerOptions.map((option) => _buildAnswerOption(option)).toList(),

                      ],
                    ),
                  ),

                  const SizedBox(height: 20), // Space for fixed bottom section
                ],
              ),
            ),
          ),

          // --- FIXED BOTTOM SECTION (Progress and Buttons) ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
             // Ensure white background for the fixed bar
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
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: currentProgress,
                  backgroundColor: AppColors.greyLight,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.blueNormal),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 20),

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
                    // Next Lesson Button (or Submit)
                    Expanded(
                      child: CustomButton(
                        text: 'Next Lesson', // Could be 'Submit' depending on flow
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
          const BottomTipBanner(
            tipText: "Loopy's Tip: What was the key factor in their success?",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}