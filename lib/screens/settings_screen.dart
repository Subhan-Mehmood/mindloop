import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_icon_button.dart';
import '../constants/custom_navbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _currentNavIndex = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 120),
                  _buildProfileSection(),
                  const SizedBox(height: 80),

                  _buildSettingsOptions(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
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

  Widget _buildProfileSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.blueDarkActive, width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset('assets/images/profile.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Name',
                style: AppFonts.H3.copyWith(
                  color: AppColors.blueDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'name@gmail.com',
                style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        CustomIconButton(
          onPressed: () {
            // Handle edit profile action
          },
          icon: Image.asset('assets/icons/edit.png', width: 20, height: 20),
          style: ButtonStyle(
            backgroundColor: AppColors.blueNormal,
            hoverBackgroundColor: AppColors.blueNormal,
            disabledBackgroundColor: AppColors.blueNormal,
            borderColor: AppColors.blueNormalActive,
            hoverBorderColor: AppColors.blueNormalActive,
            disabledBorderColor: AppColors.blueNormalActive,
            textColor: AppColors.greyDarker,
            hoverTextColor: AppColors.greyDarker,
            disabledTextColor: AppColors.greyDark,
          ),
          tooltip: 'Edit Profile',
        ),
      ],
    );
  }

  Widget _buildSettingsOptions() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Column(
        children: [
          _SettingsOption(
            title: 'Tool Preferences',
            iconPath: 'assets/icons/arrow-right.png',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.tools);
            },
          ),
          const SizedBox(height: 16),
          _SettingsOption(
            title: 'Privacy Controls',
            iconPath: 'assets/icons/arrow-right.png',
            onTap: () {
              // Handle Privacy Controls tap
            },
          ),
          const SizedBox(height: 16),
          _SettingsOption(
            title: 'Upload Management',
            iconPath: 'assets/icons/arrow-right.png',
            onTap: () {
              // Handle Upload Management tap
            },
          ),
          const SizedBox(height: 16),
          _SettingsOption(
            title: 'Find Friends',
            iconPath: 'assets/icons/arrow-right.png',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.friends);
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsOption extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;

  const _SettingsOption({
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.blueLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: AppFonts.Sub1.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.w600,
              ),
            ),
            Image.asset(
              iconPath,
              width: 24,
              height: 24,
              color: AppColors.greyDarker,
            ),
          ],
        ),
      ),
    );
  }
}
