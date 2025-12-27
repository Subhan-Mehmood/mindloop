import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class SmartSummarizerScreen extends StatelessWidget {
  const SmartSummarizerScreen({super.key});

  void _handleGenerateNew() {
    print('Generate New button tapped');
    // Logic to re-summarize or fetch new content
  }

  // Widget for the Original Text area
  Widget _buildOriginalText(String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Original Text',
          style: AppFonts.H3.copyWith(color: AppColors.blueNormalActive),
        ),
        const SizedBox(height: 10),
        Text(
          text,
          style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // Widget for the Smart Summary card
  Widget _buildSmartSummary(List<String> bulletPoints) {
    // Helper to build list items
    Widget buildBulletedList(List<String> items) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("• ", style: AppFonts.B1.copyWith(color: AppColors.greyDarker)),
              SizedBox(width: 2,),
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
        color: AppColors.blueLightHover, // Light blue/purple background
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Smart Summary',
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 10),
          buildBulletedList(bulletPoints),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data
    const String originalText = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.';
    const List<String> summaryPoints = [
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      'Integer vel nunc vel lorem aliquam consequat.',
      'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.',
      'Curabitur fringilla, metus ac posuere lacinia, tortor justo gravida ligula, sit amet malesuada elit mi et purus.',
    ];
    final ButtonStyle generateStyle = ButtonStyle.violetLight; // Assuming a distinct purple style for the primary action

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Smart Summarizer', // Screen title
      ),
      body: Column(
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Original Text
                  _buildOriginalText(originalText),

                  // 2. Smart Summary Card
                  _buildSmartSummary(summaryPoints),
                ],
              ),
            ),
          ),

          // --- FIXED BOTTOM BUTTON ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
             // Ensures the button area is clearly visible
            child: CustomButton(
              text: 'Generate New',
              onPressed: _handleGenerateNew,
              style: generateStyle,
              // Use a distinct icon for the generation action
              leadingIcon: Image.asset(
                'assets/icons/sparkles.png', // Assuming a relevant asset exists
                width: 24,
                height: 24,
                color: AppColors.violetDark,
              ),
              height: 50,
            ),
          ),

          // No Bottom Tip Banner is shown in the provided design
        ],
      ),
    );
  }
}