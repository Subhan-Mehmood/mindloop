import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';

class XPQuestsScreen extends StatelessWidget {
  const XPQuestsScreen({super.key});

  // Data structure for a single quest
  Map<String, dynamic> _createQuest({
    required String name,
    required double progress,
    required Color color,
    required bool isCompleted,
  }) {
    return {
      'name': name,
      'progress': progress,
      'color': color,
      'isCompleted': isCompleted,
    };
  }

  // Widget for a single quest item, including the progress bar and status
  Widget _buildQuestItem(Map<String, dynamic> quest) {
    final bool isCompleted = quest['isCompleted'];
    final double progress = quest['progress'];
    final Color progressColor = quest['color'];

    // Determine the style and content based on completion status
    Widget statusWidget;
    if (isCompleted) {
      // Completed quest status (Checkmark)
      statusWidget = Container(
        width: 26,
        height: 26,
        child: Image.asset('assets/icons/done.png'),
      );
    } else {
      // In-progress quest status (Percentage or Progress Bar)
      statusWidget = Text(
        '${(progress * 100).toInt()}%',
        style: AppFonts.B1.copyWith(color: progressColor),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.blueLight, // Assuming a white card background
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.greyLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Quest Name
                Text(
                  quest['name'],
                  style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                ),

                // Completion Status
                statusWidget,
              ],
            ),

            // Progress Bar (hidden if completed, but included here for consistency and design adherence)
            if (!isCompleted)

              Container(
                child: Column(
                  children: [
                    SizedBox(height: 4,),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: AppColors.greyLight,
                      valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data for Quests (matching the design screenshot colors)
    final List<Map<String, dynamic>> quests = [
      _createQuest(name: 'Quest 1', progress: 0.34, color: AppColors.redNormal, isCompleted: false),
      _createQuest(name: 'Quest 2', progress: 0.34, color: AppColors.blueNormal, isCompleted: false),
      _createQuest(name: 'Quest 3', progress: 1.0, color: AppColors.greenNormal, isCompleted: true),
      _createQuest(name: 'Quest 4', progress: 1.0, color: AppColors.greenNormal, isCompleted: true),
      _createQuest(name: 'Quest 5', progress: 1.0, color: AppColors.greenNormal, isCompleted: true),
      _createQuest(name: 'Quest 6', progress: 0.34, color: AppColors.greenNormal, isCompleted: false),
      _createQuest(name: 'Quest 7', progress: 0.34, color: AppColors.yellowNormal, isCompleted: false),
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Quests', // Title from the design screenshot
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section Title
                  Text(
                    'Your Quests',
                    style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                  ),
                  const SizedBox(height: 20),

                  // List of Quests
                  ...quests.map((quest) => _buildQuestItem(quest)).toList(),
                ],
              ),
            ),
          ),

          // --- Fixed Bottom Tip Banner ---
          const BottomTipBanner(
            tipText: "Loopy's Tip: Taking on more quests not only earns more xp but also information!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}