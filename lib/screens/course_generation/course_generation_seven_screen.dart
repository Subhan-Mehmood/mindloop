import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_eight_screen.dart';
import 'course_generation_four_screen.dart';

class CourseGenerationSevenScreen extends StatefulWidget {
  const CourseGenerationSevenScreen({super.key});

  @override
  State<CourseGenerationSevenScreen> createState() => _CourseGenerationSevenScreenState();
}

class _CourseGenerationSevenScreenState extends State<CourseGenerationSevenScreen> {
  final double _progress = 0.90; // Progress for screen 7/7

  void _handleNext() {
    print('Next button tapped. Navigating to CourseGenerationEightScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationEightScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> appliedTools = [
      {'title': 'Case Studies', 'icon': Icons.cases, 'color': AppColors.blueNormal},
      {'title': 'Mini Projects', 'icon': Icons.work, 'color': AppColors.greenNormal},
      {'title': 'Problem of the Day', 'icon': Icons.today, 'color': AppColors.violetNormal},
      {'title': 'Real-Life Simulations', 'icon': Icons.explore, 'color': AppColors.redNormal},
      {'title': 'Analogies Maker', 'icon': Icons.compare_arrows, 'color': AppColors.yellowNormal},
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

                  // Question: Applied Tools
                  Text(
                    'Which Applied & Practice Tools should we include?',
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
                    itemCount: appliedTools.length,
                    itemBuilder: (context, index) {
                      final tool = appliedTools[index];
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