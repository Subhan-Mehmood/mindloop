import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';
import '../constants/custom_navbar.dart';
import '../constants/custom_icon_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
  List<bool> _progressStates = [
    true,
    true,
    true,
    true,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildProgressSection(),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.only(left: 250),
                      child: Container(
                        width: 100,
                        height: 134,
                        child: Image.asset(
                          'assets/images/image 39.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    _buildBlurContainer(),
                    const SizedBox(height: 12),
                    _buildFeatureContainers(),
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
      ),
    );
  }
  Widget _buildProgressSection() {
    return Container(
      width: double.infinity,
      height: 88,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              'Your Progress',
              style: AppFonts.H3.copyWith(color: AppColors.blueDarkActive),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(child: _buildScrollableProgressLine()),
        ],
      ),
    );
  }

  Widget _buildScrollableProgressLine() {
    return Stack(
      children: [
        Positioned(
          left: 20,
          right: 0,
          top: 11,
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.blueDarkHover,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        SizedBox(
          height: 30,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _progressStates.length + 1,
            itemBuilder: (context, index) {
              if (index == 4) {
                return Container(
                  width: 30,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    children: [
                      CustomIconButton( // Updated to use CustomIconButton
                        onPressed: () {
                          // Handle star button tap
                        },
                        style: ButtonStyle(
                          backgroundColor: Colors.transparent,
                          hoverBackgroundColor: Colors.transparent,
                          disabledBackgroundColor: Colors.transparent,
                          borderColor: Colors.transparent,
                          hoverBorderColor: Colors.transparent,
                          disabledBorderColor: Colors.transparent,
                          textColor: AppColors.yellowNormalHover,
                          hoverTextColor: AppColors.yellowNormalHover,
                          disabledTextColor: AppColors.yellowNormalHover,
                        ),
                        icon: Image.asset(
                          'assets/icons/star.png',
                          width: 30,
                          height: 30,
                          color: AppColors.yellowNormalHover,
                        ),
                        width: 30,
                        height: 30,
                      ),
                    ],
                  ),
                );
              } else {
                int adjustedIndex = index > 4 ? index - 1 : index;
                return Container(
                  width: 30,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _progressStates[adjustedIndex] =
                                !_progressStates[adjustedIndex];
                          });
                        },
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: _progressStates[adjustedIndex]
                                ? AppColors.blueNormalActive
                                : AppColors.greyNormal,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _progressStates[adjustedIndex]
                                  ? AppColors.blueLight
                                  : AppColors.blueLight,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${adjustedIndex + 1}',
                              style: AppFonts.LabelH.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBlurContainer() {
    return Container(
      width: 150,
      height: 41,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Start Learning',
        style: AppFonts.H3.copyWith(color: AppColors.blueDarker),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFeatureContainers() {
    return Column(
      children: [
        _buildFeatureContainer(
          iconPath: 'assets/icons/note.png',
          title: 'Continue Learning',
          progressText: 'Lessons done',
          hasProgress: true,
          completedLessons: 1,
          totalLessons: 5,
          hasButton: false,
          containerIndex: 0,
        ),
        const SizedBox(height: 16),
        _buildFeatureContainer(
          iconPath: 'assets/icons/card-exchange.png',
          title: 'Review Flash Cards',
          progressText: 'Lessons completed',
          hasProgress: true,
          completedLessons: 1,
          totalLessons: 5,
          hasButton: false,
          containerIndex: 1,
        ),
        const SizedBox(height: 16),
        _buildFeatureContainer(
          iconPath: 'assets/icons/magic-wand.png',
          title: 'Generate Lesson',
          progressText: 'Get Started!',
          hasProgress: false,
          completedLessons: 0,
          totalLessons: 0,
          hasButton: true,
          containerIndex: 2,
        ),
      ],
    );
  }

  Widget _buildFeatureContainer({
    required String iconPath,
    required String title,
    required String progressText,
    required bool hasProgress,
    required int completedLessons,
    required int totalLessons,
    required bool hasButton,
    required int containerIndex,
  }) {
    bool isThirdContainer = containerIndex == 2;

    return Container(
      width: double.infinity,
      height: 115,
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isThirdContainer
              ? AppColors.violetNormal
              : AppColors.blueNormal,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Image.asset(
                    iconPath,
                    width: 45,
                    height: 45,
                  ),
                ),
              ),
              const SizedBox(width: 2),
              Text(
                title,
                style: AppFonts.H3.copyWith(
                  color: isThirdContainer
                      ? AppColors.violetDarker
                      : AppColors.blueDarker,
                ),
              ),
            ],
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (hasProgress)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: AppColors.blueLightActive,
                      border: Border.all(color: AppColors.blueNormal, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.blueLight,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.blueNormal,
                              width: 1,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(shape: BoxShape.circle),
                            child: Center(
                              child: Text(
                                '$completedLessons/$totalLessons',
                                style: AppFonts.LabelH.copyWith(
                                  color: AppColors.blueDarker,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          progressText,
                          style: AppFonts.LabelH.copyWith(
                            color: AppColors.blueDarker,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (hasButton)
                  Expanded(
                    child: CustomButton(
                      text: 'Get Started!',
                      onPressed: () {
                        // Handle generate lesson
                      },
                      style: ButtonStyle(
                        backgroundColor: AppColors.violetNormal,
                        hoverBackgroundColor: AppColors.violetNormal,
                        disabledBackgroundColor: AppColors.violetNormal,
                        borderColor: AppColors.violetNormalActive,
                        hoverBorderColor: AppColors.violetDark,
                        disabledBorderColor: AppColors.violetLight,
                        textColor: AppColors.greyLight,
                        hoverTextColor: AppColors.greyLight,
                        disabledTextColor: AppColors.greyLight,
                      ),
                    ),
                  )
                else
                  CustomIconButton( // Updated to use CustomIconButton
                    onPressed: () {
                      // Handle navigation
                    },
                    style: ButtonStyle(
                      backgroundColor: AppColors.blueNormal,
                      hoverBackgroundColor: AppColors.blueNormal,
                      disabledBackgroundColor: AppColors.blueNormal,
                      borderColor: AppColors.blueNormalActive,
                      hoverBorderColor: AppColors.blueNormalActive,
                      disabledBorderColor: AppColors.blueNormalActive,
                      textColor: AppColors.greyDarker,
                      hoverTextColor: AppColors.greyDarker,
                      disabledTextColor: AppColors.greyDarker,
                    ),
                    icon: Image.asset(
                      'assets/icons/Icons-arrow-right.png',
                      width: 24,
                      height: 24,
                      color: AppColors.greyDarker,
                    ),
                    width: 40,
                    height: 40,
                    tooltip: 'Continue',
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
