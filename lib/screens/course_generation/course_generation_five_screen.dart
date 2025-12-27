import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_four_screen.dart';
import 'course_generation_six_screen.dart';

class CourseGenerationFiveScreen extends StatefulWidget {
  const CourseGenerationFiveScreen({super.key});

  @override
  State<CourseGenerationFiveScreen> createState() => _CourseGenerationFiveScreenState();
}

class _CourseGenerationFiveScreenState extends State<CourseGenerationFiveScreen> {
  final double _progress = 0.60; // Progress for screen 5/7

  void _handleNext() {
    print('Next button tapped. Navigating to CourseGenerationSixScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationSixScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> visualTools = [
      {'title': 'Video Lessons', 'icon': Icons.video_library, 'color': AppColors.blueNormal},
      {'title': 'Podcasts', 'icon': Icons.podcasts, 'color': AppColors.greenNormal},
      {'title': 'Mind Maps', 'icon': Icons.account_tree, 'color': AppColors.violetNormal},
      {'title': 'Infographics\nGenerator', 'icon': Icons.auto_awesome, 'color': AppColors.redNormal},
      {'title': 'Timelines', 'icon': Icons.timeline, 'color': AppColors.yellowNormal},
      {'title': 'Flowcharts', 'icon': Icons.share, 'color': AppColors.blueNormal},
      {'title': 'Knowledge Webs', 'icon': Icons.language, 'color': AppColors.violetNormal},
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

                  // Question: Visual Tools
                  Text(
                    'Which Visual & Multimedia Tools should we include?',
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
                    itemCount: visualTools.length,
                    itemBuilder: (context, index) {
                      final tool = visualTools[index];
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