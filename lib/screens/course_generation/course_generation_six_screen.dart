import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_four_screen.dart';
import 'course_generation_seven_screen.dart';

class CourseGenerationSixScreen extends StatefulWidget {
  const CourseGenerationSixScreen({super.key});

  @override
  State<CourseGenerationSixScreen> createState() => _CourseGenerationSixScreenState();
}

class _CourseGenerationSixScreenState extends State<CourseGenerationSixScreen> {
  final double _progress = 0.75; // Progress for screen 6/7

  void _handleNext() {
    print('Next button tapped. Navigating to CourseGenerationSevenScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationSevenScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> creativeTools = [
      {'title': 'Story Mode', 'icon': Icons.menu_book_sharp, 'color': AppColors.blueNormal},
      {'title': 'Real-Life Examples', 'icon': Icons.lightbulb, 'color': AppColors.greenNormal},
      {'title': 'Matching Games', 'icon': Icons.casino, 'color': AppColors.violetNormal},
      {'title': 'Fill-in-the-Blank', 'icon': Icons.edit_note, 'color': AppColors.redNormal},
      {'title': 'Timed Challenges', 'icon': Icons.timer, 'color': AppColors.yellowNormal},
      {'title': 'Dialogue Podcasts', 'icon': Icons.mic, 'color': AppColors.blueNormal},
      {'title': 'Song/Poem Generator', 'icon': Icons.music_note, 'color': AppColors.violetNormal},
      {'title': 'Roleplay Mode', 'icon': Icons.people, 'color': AppColors.greenNormal},
      {'title': 'Socratic Dialogue', 'icon': Icons.question_answer, 'color': AppColors.redNormal},
      {'title': 'Teach Back Mode', 'icon': Icons.school, 'color': AppColors.yellowNormal},
      {'title': 'Challenge Builder', 'icon': Icons.build, 'color': AppColors.blueNormal},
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

                  // Question: Creative Tools
                  Text(
                    'Which Creative & Interactive Tools should we include?',
                    style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                  ),
                  const SizedBox(height: 20),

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
                    itemCount: creativeTools.length,
                    itemBuilder: (context, index) {
                      final tool = creativeTools[index];
                      return ToolSelectionTile(
                        title: tool['title'] as String,
                        icon: tool['icon'] as IconData,
                        baseColor: tool['color'] as Color,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Bottom Button using CustomButton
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