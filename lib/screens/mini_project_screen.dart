import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class MiniProjectScreen extends StatefulWidget {
  const MiniProjectScreen({super.key});

  @override
  State<MiniProjectScreen> createState() => _MiniProjectScreenState();
}

class _MiniProjectScreenState extends State<MiniProjectScreen> {
  int _selectedProjectIndex = -1;

  final List<ProjectCard> _projects = [
    ProjectCard(
      title: 'Project 1',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.violetLight,
      iconColor: AppColors.violetNormalHover,
    ),
    ProjectCard(
      title: 'Project 2',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.redLight,
      iconColor: AppColors.redNormal,
    ),
    ProjectCard(
      title: 'Project 3',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.greenLight,
      iconColor: AppColors.greenNormal,
    ),
    ProjectCard(
      title: 'Project 4',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.yellowLight,
      iconColor: AppColors.yellowNormal,
    ),
    ProjectCard(
      title: 'Project 5',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.blueLight,
      iconColor: AppColors.blueNormal,
    ),
    ProjectCard(
      title: 'Project 6',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      iconPath: 'assets/icons/star.png',
      titleColor: AppColors.greyDarker,
      descColor: AppColors.greyDark,
      backgroundColor: AppColors.greyLight,
      iconColor: AppColors.greyNormal,
    ),
  ];

  void _handleProjectSelect(int index) {
    setState(() {
      _selectedProjectIndex = index;
    });
    // Handle project selection
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Mini Project'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose a project to apply your knowledge',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                    ),
                  ),
                  const SizedBox(height: 30),

                  Column(
                    children: _projects.asMap().entries.map((entry) {
                      final index = entry.key;
                      final project = entry.value;
                      final isSelected = index == _selectedProjectIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: _ProjectCard(
                          title: project.title,
                          description: project.description,
                          iconPath: project.iconPath,
                          titleColor: project.titleColor,
                          descColor: project.descColor,
                          backgroundColor: project.backgroundColor,
                          iconColor: project.iconColor,
                          isSelected: isSelected,
                          onTap: () => _handleProjectSelect(index),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Bottom tip banner
          BottomTipBanner(
            tipText: "Loopy's Tip: Pick a project that excites you! Learning is more fun when we're engaged.",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}

class ProjectCard {
  final String title;
  final String description;
  final String iconPath;
  final Color backgroundColor;
  final Color titleColor;
  final Color descColor;
  final Color iconColor;

  const ProjectCard({
    required this.title,
    required this.description,
    required this.iconPath,
    required this.backgroundColor,
    required this.titleColor,
    required this.descColor,
    required this.iconColor,
  });
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconPath;
  final Color backgroundColor;
  final Color titleColor;
  final Color descColor;
  final Color iconColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _ProjectCard({
    required this.title,
    required this.description,
    required this.iconPath,
    required this.backgroundColor,
    required this.titleColor,
    required this.descColor,
    required this.iconColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 123,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
            color: iconColor,
            width: 2,
          )
              : null,
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    child: Center(
                      child: Image.asset(
                        iconPath,
                        width: 24,
                        height: 24,
                        color: iconColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppFonts.H3.copyWith(
                            color: titleColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          description,
                          style: AppFonts.B1.copyWith(
                            color: descColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // Selection indicator
                  if (isSelected)
                    Icon(
                      Icons.check_circle,
                      color: iconColor,
                      size: 24,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}