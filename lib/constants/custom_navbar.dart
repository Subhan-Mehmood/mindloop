import 'dart:ui';

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_routes.dart';

class CustomNavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20), // Added margin to move it down
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 10.0,
            sigmaY: 10.0,
          ),
          child: Container(
            width: double.infinity,
            height: 84,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.blueNormal, width: 1),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blueNormal.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white.withOpacity(0.1),
              ),
              child: Row(
                children: [
                  _buildNavItem(
                    0,
                    'Home',
                    'assets/icons/home.png',
                    AppRoutes.home,
                  ),
                  _buildNavItem(
                    1,
                    'Lessons',
                    'assets/icons/notee.png',
                    AppRoutes.lessons,
                  ),
                  _buildNavItem(
                    2,
                    'Wins',
                    'assets/icons/champion.png',
                    AppRoutes.wins,
                  ),
                  _buildNavItem(
                    3,
                    'Analytics',
                    'assets/icons/dashboard.png',
                    AppRoutes.analytics,
                  ),
                  _buildNavItem(
                    4,
                    'Settings',
                    'assets/icons/settings.png',
                    AppRoutes.settings,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      int index,
      String text,
      String iconPath,
      String routeName,
      ) {
    bool isSelected = widget.currentIndex == index;

    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, routeName);
              widget.onTap(index);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.blueLightActive
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.blueNormal : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    iconPath,
                    width: 20,
                    height: 20,
                    color: isSelected
                        ? AppColors.blueDarker
                        : AppColors.greyDarkHover,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    text,
                    style: AppFonts.Navbar.copyWith(
                      color: isSelected
                          ? AppColors.blueDarker
                          : AppColors.greyDarkHover,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}