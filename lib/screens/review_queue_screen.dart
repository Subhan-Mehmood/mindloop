import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';

class ReviewQueueScreen extends StatelessWidget {
  const ReviewQueueScreen({super.key});

  // Data structure for a single review item
  Map<String, dynamic> _createReviewItem({
    required String title,
    required String deadline,
    required double progress,
    required String priority, // 'High', 'Medium', 'Low'
  }) {
    return {
      'title': title,
      'deadline': deadline,
      'progress': progress,
      'priority': priority,
    };
  }

  // Helper method to get color for the priority badge and progress text
  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return AppColors.redNormalActive;
      case 'Medium':
        return AppColors.yellowNormalActive;
      case 'Low':
        return AppColors.greenNormalActive;
      default:
        return AppColors.greyDarker;
    }
  }

  // Widget for the Priority Badge
  Widget _buildPriorityBadge(String priority) {
    final Color color = _getPriorityColor(priority);
    final Color bgColor = color.withOpacity(0.1);

    return Container(
      height: 26,

      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$priority Priority',
        style: AppFonts.LabelH.copyWith(color: color),
      ),
    );
  }

  // Widget for a single review queue item card
  Widget _buildReviewCard(Map<String, dynamic> item) {
    final Color priorityColor = _getPriorityColor(item['priority']);
    final double progress = item['progress'];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          print('Tapped to view ${item['title']} review');
          // Add navigation logic here
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title
                Text(
                  item['title'],
                  style: AppFonts.Sub1.copyWith(color: AppColors.blueDarker),
                ),
                // Arrow Icon
                Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.greyDarker),
              ],
            ),
            const SizedBox(height: 6),

            // Deadline and Priority
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Deadline
                Text(
                  'Deadline: ${item['deadline']}',
                  style: AppFonts.Label.copyWith(color: AppColors.blueDarker),
                ),
                // Priority Badge
                _buildPriorityBadge(item['priority']),
              ],
            ),
            const SizedBox(height: 8),

            // Progress Bar and Text
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress',
                  style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: AppFonts.B1.copyWith(color: AppColors.blueNormalActive),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // Progress Indicator
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.greyLightActive,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.blueNormal),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data for the Review Queue
    final List<Map<String, dynamic>> reviewItems = [
      _createReviewItem(title: 'Chemistry Lab', deadline: '12-Sep-2025', progress: 0.34, priority: 'High'),
      _createReviewItem(title: 'Chemistry Lab', deadline: '12-Sep-2025', progress: 0.34, priority: 'Low'),
      _createReviewItem(title: 'Chemistry Lab', deadline: '12-Sep-2025', progress: 0.34, priority: 'Medium'),
      _createReviewItem(title: 'Chemistry Lab', deadline: '12-Sep-2025', progress: 0.34, priority: 'Low'),
      _createReviewItem(title: 'Chemistry Lab', deadline: '12-Sep-2025', progress: 0.34, priority: 'High'),
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Review Queue',
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white
        ),
        child: Column(
          children: [
            // --- Scrollable Content Area ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  children: reviewItems.map((item) => _buildReviewCard(item)).toList(),
                ),
              ),
            ),

            // --- Fixed Bottom Tip Banner ---
            const BottomTipBanner(
              tipText: "I've scheduled your chemistry review for an optimal review before your quiz!",
              iconAssetPath: 'assets/images/loopy_icon.png', // Placeholder asset
              // The banner in the design is wider and has a different background color,
              // but we'll use the existing BottomTipBanner component structure.
            ),
          ],
        ),
      ),
    );
  }
}