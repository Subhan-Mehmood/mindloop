import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_four_screen.dart';
import 'course_generation_ten_screen.dart';

class CourseGenerationNineScreen extends StatefulWidget {
  const CourseGenerationNineScreen({super.key});

  @override
  State<CourseGenerationNineScreen> createState() => _CourseGenerationNineScreenState();
}

class _CourseGenerationNineScreenState extends State<CourseGenerationNineScreen> {
  final double _progress = 1.0; // Progress for screen 9

  void _handleNext() {
    print('Next button tapped. Navigating to CourseGenerationTenScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationTenScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> languageTools = [
      {'title': 'Speech-to-Text Learning', 'icon': Icons.mic, 'color': AppColors.blueNormal},
      {'title': 'Pronunciation Practice', 'icon': Icons.record_voice_over, 'color': AppColors.greenNormal},
      {'title': 'Dialogue Podcasts', 'icon': Icons.podcasts, 'color': AppColors.violetNormal},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top Progress Bar
          const SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: CustomProgressBar(
              progress: _progress,
              height: 8.0,
              gradientColors: const [AppColors.blueNormal, AppColors.violetNormal],
            ),
          ),
          const SizedBox(height: 10),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Loopy Image
                  const SizedBox(height: 30),
                  Center(
                    child: Image.asset(
                      'assets/images/image 37.png',
                      width: 120,
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Question: Language Tools
                  Text(
                    'Which Language & Speaking Tools should we include?',
                    style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                  ),

                  // Tools Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: languageTools.length,
                    itemBuilder: (context, index) {
                      final tool = languageTools[index];
                      return ToolSelectionTile(
                        title: tool['title'] as String,
                        icon: tool['icon'] as IconData,
                        baseColor: tool['color'] as Color,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Next Button using CustomButton
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: CustomButton(
              text: 'Next',
              onPressed: _handleNext,
              style: ButtonStyle.blueDark,
              trailingIcon: Icon(
                Icons.arrow_forward,
                color: AppColors.greyDarker,
                size: 24,
              ),
              height: 40,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}