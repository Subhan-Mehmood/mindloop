import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class FlashcardsTwoScreen extends StatefulWidget {
  const FlashcardsTwoScreen({super.key});

  @override
  State<FlashcardsTwoScreen> createState() => _FlashcardsTwoScreenState();
}

class _FlashcardsTwoScreenState extends State<FlashcardsTwoScreen> {
  @override
  Widget build(BuildContext context) {
    const String categoriesText =
        'Pick a set to start practicing or create a new set to work on';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Flashcards'),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 5),
                    Text(
                      'Categories',
                      style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      categoriesText,
                      style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                    ),
                    const SizedBox(height: 20),
                    _buildStatsCards(),
                    const SizedBox(height: 24),
                    _buildCategoriesSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'Favorites',
            description: '100 cards',
            iconPath: 'assets/icons/star.png',
            titleColor: AppColors.greyDarker,
            descColor: AppColors.greyDarker,
            color: AppColors.violetLight,
            iconColor: AppColors.violetNormalActive,
            hasCircleBackground: false,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'New',
            description: 'Create instantly',
            iconPath: 'assets/icons/plus-sign.png',
            titleColor: AppColors.greyDarker,
            descColor: AppColors.greyDarker,
            color: AppColors.violetLight,
            iconColor: AppColors.violetNormalActive,
            hasCircleBackground: true,
          ),
        ),
      ],
    );
  }
  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Categories',
          style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
        ),
        const SizedBox(height: 16),
        _buildCategoryItem(
          title: 'Topic 1',
          percentage: '34%',
          hasProgress: true,
          progressValue: 0.34,
          progressColor: AppColors.redNormalActive,
          percentageColor: AppColors.redNormalActive,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 2',
          percentage: '34%',
          hasProgress: true,
          progressValue: 0.34,
          progressColor: AppColors.blueNormal,
          percentageColor: AppColors.blueNormal,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 3',
          hasProgress: false,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 4',
          hasProgress: false,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 5',
          hasProgress: false,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 6',
          percentage: '34%',
          hasProgress: true,
          progressValue: 0.34,
          progressColor: AppColors.greenNormalActive,
          percentageColor: AppColors.greenNormalActive,
        ),
        const SizedBox(height: 12),
        _buildCategoryItem(
          title: 'Topic 7',
          percentage: '34%',
          hasProgress: true,
          progressValue: 0.34,
          progressColor: AppColors.yellowNormalActive,
          percentageColor: AppColors.yellowNormalActive,
        ),
      ],
    );
  }
  Widget _buildCategoryItem({
    required String title,
    String? percentage,
    required bool hasProgress,
    double? progressValue,
    Color? progressColor,
    Color? percentageColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppFonts.Sub1.copyWith(
                  color: AppColors.greyDarker,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (hasProgress && percentage != null)
                Text(
                  percentage,
                  style: AppFonts.B1.copyWith(
                    color: percentageColor ?? AppColors.greyDarker, // Different color for percentage
                    fontWeight: FontWeight.bold,
                  ),
                )
              else if (!hasProgress)
                Image.asset(
                  'assets/icons/done.png',
                  width: 26,
                  height: 24,
                ),
            ],
          ),
          if (hasProgress && progressValue != null && progressColor != null) ...[
            const SizedBox(height: 8),
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.greyLightActive,
                borderRadius: BorderRadius.circular(12),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progressValue,
                child: Container(
                  decoration: BoxDecoration(
                    color: progressColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconPath;
  final Color color;
  final Color titleColor;
  final Color descColor;
  final Color iconColor;
  final bool hasCircleBackground;

  const _StatCard({
    required this.title,
    required this.description,
    required this.iconPath,
    required this.color,
    required this.titleColor,
    required this.descColor,
    required this.iconColor,
    required this.hasCircleBackground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 108,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hasCircleBackground)
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.violetLightActive,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        iconPath,
                        width: 24,
                        height: 24,
                        color: iconColor,
                      ),
                    ),
                  )
                else
                  Image.asset(
                    iconPath,
                    width: 24,
                    height: 24,
                    color: iconColor,
                  ),
                SizedBox(height: 10),
                Text(
                  title,
                  style: AppFonts.Sub1.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 2),
                Text(
                  description,
                  style: AppFonts.B1.copyWith(color: descColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}