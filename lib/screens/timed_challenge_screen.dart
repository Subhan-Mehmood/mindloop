import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class TimedChallengeScreen extends StatefulWidget {
  const TimedChallengeScreen({super.key});

  @override
  State<TimedChallengeScreen> createState() => _TimedChallengeScreenState();
}

class _TimedChallengeScreenState extends State<TimedChallengeScreen> {
  int? _selectedOption;

  final List<String> _analogyOptions = [
    'Answer option 1',
    'Answer option 1',
    'Answer option 1',
    'Answer option 1',
  ];

  void _handlePrevious() {
    // Handle previous action
    print('Previous pressed');
  }

  void _handleNextQuestion() {
    // Handle next question action
    setState(() {
      _selectedOption = null;
    });
    print('Next Question pressed');
  }

  void _handleOptionSelect(int index) {
    setState(() {
      _selectedOption = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Timed Challenge'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Center(
                    child: Container(
                      width: 196,
                      height: 6,
                      child: Image.asset(
                        'assets/images/Frame 16.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Question 1',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Question is question is question is question is question is question is question is question',
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.greyDarker,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Time Remaining Container - Reduced width and aligned to left
                  Container(
                    width: 140, // Reduced width
                    height: 24,
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.redLightActive,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Remaining 0:47',
                          style: AppFonts.Label.copyWith(
                            color: AppColors.greyDarker,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Column(
                    children: _analogyOptions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      final isSelected = _selectedOption == index;

                      return GestureDetector(
                        onTap: () => _handleOptionSelect(index),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.blueLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.blueNormal,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                isSelected
                                    ? 'assets/icons/Radio_button_select.png'
                                    : 'assets/icons/Radio_button_unselect.png',
                                width: 20,
                                height: 20,
                                color: isSelected
                                    ? AppColors.blueNormalActive
                                    : AppColors.greyDark,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  option,
                                  style: AppFonts.B1.copyWith(
                                    color: AppColors.greyDarker,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 2.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/images/Group 27.png',
                  width: 80,
                  height: 80,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 120,
                  child: CustomButton(
                    leadingIcon: Image.asset(
                      'assets/icons/Icons-arrow-left.png',
                      width: 24,
                      height: 24,
                      color: AppColors.blueDark,
                    ),
                    text: 'Previous',
                    onPressed: _handlePrevious,
                    style: ButtonStyle.blueLight,
                  ),
                ),
                Container(
                  width: 160,
                  child: CustomButton(
                    text: 'Next Question',
                    onPressed: _handleNextQuestion,
                    style: ButtonStyle.blueDark,
                    trailingIcon: Image.asset(
                      'assets/icons/Icons-arrow-right.png',
                      width: 24,
                      height: 24,
                      color: AppColors.greyDarker,
                    ),
                  ),
                ),
              ],
            ),
          ),
          BottomTipBanner(
            tipText: "Loopy's Hint: Do the max questions before your time runs out!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}