import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_routes.dart';
import 'package:mindloop_ai/screens/achievements_screen.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_navbar.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _currentNavIndex = 3;

  void _navigateToScreen(BuildContext context, String screenName) {
    switch (screenName) {
      case 'Badges':
        Navigator.pushNamed(context, AppRoutes.achievements);
        break;
      case 'XPs':
        Navigator.pushNamed(context, AppRoutes.achievements);
        break;
      case 'Streaks':
        Navigator.pushNamed(context, AppRoutes.achievements);
        break;
      case 'Diamond':
        Navigator.pushNamed(context, AppRoutes.achievements);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 160,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,
              height: 366,
              child: Image.asset(
                'assets/images/Rectangle 4.png',
                fit: BoxFit.fill,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Container(
                    width: 344,
                    height: 105,
                    child: _buildStatsCards(),
                  ),
                  const SizedBox(height: 2),

                  _buildChartSection(),
                  const SizedBox(height: 42),

                  _buildImprovementSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: CustomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (index) {
                setState(() {
                  _currentNavIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => _navigateToScreen(context, 'Badges'),
            child: _StatCard(
              count: '12',
              title: 'Badges',
              iconPath: 'assets/images/treasure.png',
              countColor: AppColors.violetDarkActive,
              titleColor: AppColors.greyDarker,
              color: AppColors.violetLightActive,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () => _navigateToScreen(context, 'XPs'),
            child: _StatCard(
              count: '12',
              title: 'Total XPs',
              iconPath: 'assets/images/xp.png',
              countColor: AppColors.yellowDarkActive,
              titleColor: AppColors.greyDarker,
              color: AppColors.yellowLightActive,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () => _navigateToScreen(context, 'Streaks'),
            child: _StatCard(
              count: '12',
              title: 'Streaks',
              iconPath: 'assets/images/plant.png',
              countColor: AppColors.greenDarkActive,
              titleColor: AppColors.greyDarker,
              color: AppColors.greenLightActive,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () => _navigateToScreen(context, 'Diamond'),
            child: _StatCard(
              count: '12',
              title: 'Diamond',
              iconPath: 'assets/images/diamond.png',
              countColor: AppColors.blueDarkActive,
              titleColor: AppColors.blueDarker,
              color: AppColors.blueLightActive,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChartSection() {
    return Container(
      height: 300,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Image.asset(
        'assets/images/chart.png',
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildImprovementSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Make yourself stronger by:',
          style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
        ),
        const SizedBox(height: 10),
        _ImprovementCard(
          title: 'Pronunciation',
          lessons: ['Lesson XYZ', 'Lesson XYZ'],
        ),
        const SizedBox(height: 10),
        _ImprovementCard(
          title: 'Fluency',
          lessons: ['Lesson ABC', 'Lesson DEF'],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String count;
  final String title;
  final String iconPath;
  final Color color;
  final Color countColor;
  final Color titleColor;

  const _StatCard({
    required this.count,
    required this.title,
    required this.iconPath,
    required this.color,
    required this.countColor,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 76,
            height: 74,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    count,
                    style: AppFonts.H2.copyWith(color: countColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: AppFonts.Label.copyWith(color: titleColor),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -20,
            left: -12,
            child: Container(
              width: 42,
              height: 42,
              child: Center(
                child: Image.asset(
                  iconPath,
                  width: 42,
                  height: 42,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImprovementCard extends StatelessWidget {
  final String title;
  final List<String> lessons;

  const _ImprovementCard({required this.title, required this.lessons});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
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
            ],
          ),
          const SizedBox(height: 4),
          ...lessons.map(
                (lesson) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.blueLightActive,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        lesson,
                        style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      child: Image.asset(
                        'assets/icons/arrow-right.png',
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}