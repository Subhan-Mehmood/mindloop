import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'package:mindloop_ai/screens/confirmcoursegenerated_screen.dart';
import 'course_generation_four_screen.dart';

class CourseGenerationTenScreen extends StatefulWidget {
  const CourseGenerationTenScreen({super.key});

  @override
  State<CourseGenerationTenScreen> createState() => _CourseGenerationTenScreenState();
}

class _CourseGenerationTenScreenState extends State<CourseGenerationTenScreen> {
  final double _progress = 1.0; // Progress for final screen

  void _handleComplete() {
    print('Complete Course Generation button tapped!');
    // TODO: Implement final course generation and save logic
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ConfirmationCourseGeneratedScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> realWorldTools = [
      {'title': 'Coding Simulations', 'icon': Icons.code, 'color': AppColors.blueNormal},
      {'title': 'Science Experiments', 'icon': Icons.science, 'color': AppColors.greenNormal},
      {'title': 'Math Sandboxes', 'icon': Icons.calculate, 'color': AppColors.violetNormal},
      {'title': 'Language Roleplays', 'icon': Icons.chat, 'color': AppColors.redNormal},
      {'title': 'Business Simulations', 'icon': Icons.business, 'color': AppColors.yellowNormal},
      {'title': 'Life Skills Practice', 'icon': Icons.self_improvement, 'color': AppColors.blueNormal},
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

                  Text(
                    'Which Real World Practice Tools should we include?',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.greyDarker,
                      fontWeight: FontWeight.bold,
                    ),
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
                    itemCount: realWorldTools.length,
                    itemBuilder: (context, index) {
                      final tool = realWorldTools[index];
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

          // Complete Course Generation Button using CustomButton
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: CustomButton(
              text: 'Complete Course Generation',
              onPressed: _handleComplete,
              style: ButtonStyle.violetDark,
              leadingIcon: Icon(
                Icons.rocket_launch,
                color: Colors.white,
                size: 24,
              ),
              height: 50,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}