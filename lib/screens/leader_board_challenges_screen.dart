import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class LeaderBoardChallengesScreen extends StatefulWidget {
  const LeaderBoardChallengesScreen({super.key});

  @override
  State<LeaderBoardChallengesScreen> createState() =>
      _LeaderBoardChallengesScreenState();
}

class _LeaderBoardChallengesScreenState
    extends State<LeaderBoardChallengesScreen> {
  int? _selectedOption;

  final List<String> _LeaderBoardOptions = [
    'Answer option 1',
    'Answer option 2',
    'Answer option 3',
    'Answer option 4',
  ];

  void _handleOptionSelect(int index) {
    setState(() {
      _selectedOption = index;
    });
  }

  void _handleNextQuestion() {
    print('Next Question pressed');
  }

  void _handleGenerate() {
    // Handle save action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Leader Board Challenges'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'Question 1',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.violetNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Question is question is question is question is question is question is question is question is question',
                    style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
                  ),
                  const SizedBox(height: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Column(
                        children: _LeaderBoardOptions.asMap().entries.map((
                          entry,
                        ) {
                          final index = entry.key;
                          final option = entry.value;
                          final isSelected = _selectedOption == index;
                          return GestureDetector(
                            onTap: () => _handleOptionSelect(index),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 24),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.violetLight,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.violetNormal,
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
                                    color: AppColors.violetNormal,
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
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/image 49.png',
                        width: 150,
                        height: 190,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [SizedBox(height: 60)],
                        ),
                      ),
                      Container(
                        width: 100,
                        child: CustomButton(
                          text: 'Next',
                          onPressed: _handleNextQuestion,
                          style: ButtonStyle(
                            backgroundColor: AppColors.violetLight,
                            hoverBackgroundColor: AppColors.violetLight,
                            disabledBackgroundColor: AppColors.violetLight,
                            borderColor: AppColors.violetNormal,
                            hoverBorderColor: AppColors.violetNormal,
                            disabledBorderColor: AppColors.violetNormal,
                            textColor: AppColors.violetDark,
                            hoverTextColor: AppColors.violetDark,
                            disabledTextColor: AppColors.violetDark,
                          ),
                          trailingIcon: Image.asset(
                            'assets/icons/Icons-arrow-right.png',
                            width: 24,
                            height: 24,
                            color: AppColors.violetDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          BottomTipBanner(
            tipText:
                "Loopy's Tip: Solving leaderboard challenges earns you twice the xp of others",
          ),
        ],
      ),
    );
  }
}
