import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/custom_progress_bar.dart';
import 'course_generation_four_screen.dart';
import 'course_generation_nine_screen.dart';

class CourseGenerationEightScreen extends StatefulWidget {
  const CourseGenerationEightScreen({super.key});

  @override
  State<CourseGenerationEightScreen> createState() => _CourseGenerationEightScreenState();
}

class _CourseGenerationEightScreenState extends State<CourseGenerationEightScreen> {
  final double _progress = 1.0; // Progress for final screen 8/8

  void _handleGenerate() {
    print('Generate Course button tapped. Course generation complete!');
    // TODO: Implement final course generation logic
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationNineScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> productivityTools = [
      {'title': 'Smart Summarizer', 'icon': Icons.summarize, 'color': AppColors.blueNormal},
      {'title': 'Notebook &\nAnnotations', 'icon': Icons.note_alt, 'color': AppColors.greenNormal},
      {'title': 'Daily Goal Planner', 'icon': Icons.flag, 'color': AppColors.violetNormal},
      {'title': 'Study Journal\nPrompts', 'icon': Icons.book, 'color': AppColors.redNormal},
      {'title': 'XP Quests', 'icon': Icons.auto_awesome, 'color': AppColors.yellowNormal},
      {'title': 'Mystery Chests', 'icon': Icons.celebration, 'color': AppColors.blueNormal},
      {'title': 'Leaderboards', 'icon': Icons.leaderboard, 'color': AppColors.greenNormal},
      {'title': 'Peer Challenges', 'icon': Icons.people, 'color': AppColors.violetNormal},
      {'title': 'Community Marketplace', 'icon': Icons.store, 'color': AppColors.redNormal},
      {'title': 'Highlight &\nAnnotate Tool', 'icon': Icons.edit, 'color': AppColors.yellowNormal},
      {'title': 'Learning Playlist', 'icon': Icons.playlist_play, 'color': AppColors.blueNormal},
      {'title': 'Adaptive Review Queue', 'icon': Icons.schedule, 'color': AppColors.greenNormal},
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

                  // Question: Productivity Tools
                  Text(
                    'Which Productivity & Review Tools should we include?',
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
                    itemCount: productivityTools.length,
                    itemBuilder: (context, index) {
                      final tool = productivityTools[index];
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

          // Generate Course Button using CustomButton
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: CustomButton(
              text: 'Generate Course',
              onPressed: _handleGenerate,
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