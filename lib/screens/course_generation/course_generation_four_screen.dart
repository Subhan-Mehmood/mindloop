import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_five_screen.dart';

// Reusable component for the selectable tiles
class ToolSelectionTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color baseColor;

  const ToolSelectionTile({
    required this.title,
    required this.icon,
    required this.baseColor,
    super.key,
  });

  @override
  State<ToolSelectionTile> createState() => _ToolSelectionTileState();
}

class _ToolSelectionTileState extends State<ToolSelectionTile> {
  bool _isSelected = false;

  void _toggleSelection() {
    setState(() {
      _isSelected = !_isSelected;
      print('Toggled ${widget.title}: $_isSelected');
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _toggleSelection,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _isSelected ? widget.baseColor.withOpacity(0.2) : AppColors.greyLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isSelected ? widget.baseColor : Colors.transparent,
            width: 3,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, size: 40, color: _isSelected ? widget.baseColor : AppColors.greyDarker),
            const SizedBox(height: 8),
            Text(
              widget.title,
              style: AppFonts.B1.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class CourseGenerationFourScreen extends StatefulWidget {
  const CourseGenerationFourScreen({super.key});

  @override
  State<CourseGenerationFourScreen> createState() => _CourseGenerationFourScreenState();
}

class _CourseGenerationFourScreenState extends State<CourseGenerationFourScreen> {
  final double _progress = 0.45; // Progress for screen 4/7

  void _handleNext() {
    print('Next button tapped. Navigating to CourseGenerationFiveScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationFiveScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> coreTools = [
      {'title': 'Lessons', 'icon': Icons.article, 'color': AppColors.blueNormal},
      {'title': 'Quizzes', 'icon': Icons.quiz, 'color': AppColors.greenNormal},
      {'title': 'Flashcards', 'icon': Icons.lightbulb, 'color': AppColors.violetNormal},
      {'title': 'Practice Tests', 'icon': Icons.assignment, 'color': AppColors.redNormal},
      {'title': 'Step-by-step\nSolvers', 'icon': Icons.functions, 'color': AppColors.yellowNormal},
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

SizedBox(height: 10,),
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

                  // Question: Core Tools
                  Text(
                    'Which Core Learning Tools would you like to use? (Select 1+)',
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
                    itemCount: coreTools.length,
                    itemBuilder: (context, index) {
                      final tool = coreTools[index];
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