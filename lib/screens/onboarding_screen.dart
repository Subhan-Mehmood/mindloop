import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';
import '../constants/custom_icon_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _selectedLearningStyle = -1;
  int _selectedStudyTime = -1;
  int _selectedMotivation = -1;

  final List<String> _learningStyles = ['Visual', 'Auditory', 'Practice'];
  final List<String> _studyTimes = [
    '10>',
    '10-15',
    '16-25',
    '26-35',
    '35-45',
    '45<',
  ];
  final List<String> _motivations = ['Streak', 'Rewards'];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 600;
    final bool isLargeScreen = screenWidth > 900;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 16 : 32,
            vertical: isSmallScreen ? 16 : 0,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: isSmallScreen ? 40 : 60),

                // Welcome Title
                Container(
                  width: double.infinity,
                  child: Text(
                    'Welcome to Mind Loop!',
                    style: isSmallScreen
                        ? AppFonts.H3.copyWith(color: AppColors.blueDark)
                        : AppFonts.H2.copyWith(color: AppColors.blueDark),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 24),
                _buildLearningStyleSection(isSmallScreen),

                const SizedBox(height: 20),
                _buildStudyTimeSection(isSmallScreen),

                const SizedBox(height: 20),
                _buildMotivationSection(isSmallScreen),

                const SizedBox(height: 20),
                _buildCharacterAndButtonRow(isSmallScreen, isLargeScreen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLearningStyleSection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.blueNormal, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'What is your learning style?',
            style: isSmallScreen
                ? AppFonts.B1.copyWith(color: AppColors.blueDark, fontWeight: FontWeight.bold)
                : AppFonts.H3.copyWith(color: AppColors.blueDark),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(_learningStyles.length, (index) {
              return _buildLearningStyleTab(_learningStyles[index], index, isSmallScreen);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningStyleTab(String text, int index, bool isSmallScreen) {
    bool isSelected = _selectedLearningStyle == index;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedLearningStyle = index;
          });
        },
        child: Container(
          width: isSmallScreen ? 80 : 93.67,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.blueNormal : AppColors.greyLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.blueNormal : AppColors.greyNormal,
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: AppFonts.Sub1.copyWith(
                color: isSelected ? AppColors.greyDarker : AppColors.greyNormal,
                fontSize: isSmallScreen ? 12 : null,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudyTimeSection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.blueNormal, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'How much time per week do you spend time on studying?',
            style: isSmallScreen
                ? AppFonts.B1.copyWith(color: AppColors.blueDark, fontWeight: FontWeight.bold)
                : AppFonts.H3.copyWith(color: AppColors.blueDark),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // Study time options in a responsive grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isSmallScreen ? 2 : 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: isSmallScreen ? 2.5 : 3.0,
            children: List.generate(_studyTimes.length, (index) {
              return _buildStudyTimeTab(_studyTimes[index], index, isSmallScreen);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStudyTimeTab(String text, int index, bool isSmallScreen) {
    bool isSelected = _selectedStudyTime == index;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedStudyTime = index;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColors.blueNormal : AppColors.greyLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.blueNormal : AppColors.greyNormal,
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: AppFonts.Sub1.copyWith(
                color: isSelected ? AppColors.greyDarker : AppColors.greyNormal,
                fontSize: isSmallScreen ? 12 : null,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMotivationSection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.blueNormal, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'What Motivates you?',
            style: isSmallScreen
                ? AppFonts.B1.copyWith(color: AppColors.blueDark, fontWeight: FontWeight.bold)
                : AppFonts.H3.copyWith(color: AppColors.blueDark),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // Motivation Options
          Row(
            children: List.generate(_motivations.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < _motivations.length - 1 ? 10 : 0,
                  ),
                  child: _buildMotivationTab(_motivations[index], index, isSmallScreen),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationTab(String text, int index, bool isSmallScreen) {
    bool isSelected = _selectedMotivation == index;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedMotivation = index;
          });
        },
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.blueNormal : AppColors.greyLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.blueNormal : AppColors.greyNormal,
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: AppFonts.Sub1.copyWith(
                color: isSelected ? AppColors.greyDarker : AppColors.greyNormal,
                fontSize: isSmallScreen ? 12 : null,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCharacterAndButtonRow(bool isSmallScreen, bool isLargeScreen) {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Character Image - Responsive sizing
          Flexible(
            flex: isSmallScreen ? 2 : 3,
            child: Image.asset(
              'assets/images/image 42.png',
              width: isSmallScreen ? 120 : (isLargeScreen ? 200 : 176),
              height: isSmallScreen ? 160 : (isLargeScreen ? 270 : 237),
              fit: BoxFit.contain,
            ),
          ),

          // Buttons Column
          Flexible(
            flex: isSmallScreen ? 3 : 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildArrowIconButton(isSmallScreen),
                const SizedBox(height: 16),
                CustomButton(
                  text: 'Skip',
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.placement);
                  },
                  width: isSmallScreen ? 70 : 88,
                  height: 40,
                  style: ButtonStyle(
                    backgroundColor: AppColors.blueLight,
                    hoverBackgroundColor: AppColors.blueLight,
                    disabledBackgroundColor: AppColors.blueLight,
                    borderColor: AppColors.blueNormal,
                    hoverBorderColor: AppColors.blueNormal,
                    disabledBorderColor: AppColors.blueNormal,
                    textColor: AppColors.blueDark,
                    hoverTextColor: AppColors.blueDark,
                    disabledTextColor: AppColors.blueDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArrowIconButton(bool isSmallScreen) {
    return CustomIconButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.placement);
      },
      style: ButtonStyle(
        backgroundColor: AppColors.blueNormal,
        hoverBackgroundColor: AppColors.blueNormal,
        disabledBackgroundColor: AppColors.greyLight,
        borderColor: AppColors.blueNormal,
        hoverBorderColor: AppColors.blueNormal,
        disabledBorderColor: AppColors.greyNormal,
        textColor: AppColors.greyDarker,
        hoverTextColor: AppColors.greyDarker,
        disabledTextColor: AppColors.greyDark,
      ),
      icon: Image.asset(
        'assets/icons/Icons-arrow-right.png',
        width: isSmallScreen ? 20 : 24,
        height: isSmallScreen ? 20 : 24,
        color: AppColors.greyDarker,
      ),
      width: isSmallScreen ? 36 : 40,
      height: isSmallScreen ? 36 : 40,
      tooltip: 'Continue',
    );
  }
}