import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class LifeSkillsPracticeScreen extends StatefulWidget {
  const LifeSkillsPracticeScreen({super.key});

  @override
  State<LifeSkillsPracticeScreen> createState() => _LifeSkillsPracticeScreenState();
}

class _LifeSkillsPracticeScreenState extends State<LifeSkillsPracticeScreen> {
  int? _selectedOption;

  final List<String> _options = [
    "Tell them to relax and stop overreacting.",
    "Listen and ask what's bothering them.",
    "Ignore the situation and continue working.",
    "Apologize for your part and suggest sharing tasks equally.",
  ];

  void _handlePrevious() {
    // Handle previous button action
  }

  void _handleNext() {
    // Handle next button action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Life Skills Practice'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Project Scenario',
                          style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                        ),
                        SizedBox(height: 12),
                        Text(
                          "You're at a group project meeting. One teammate is frustrated that others aren't contributing enough. The atmosphere is tense. How do you respond?",
                          style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: List.generate(_options.length, (index) {
                      return _buildOptionItem(
                        text: _options[index],
                        isSelected: _selectedOption == index,
                        onTap: () {
                          setState(() {
                            _selectedOption = index;
                          });
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/image 48.png',
                        width: 80,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.blueLightActive,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          child: Text(
                            'What is your next move?',
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          Container(
            color: Colors.transparent,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Previous',
                          onPressed: _handlePrevious,
                          style: ButtonStyle.blueLight,
                          height: 40,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomButton(
                          text: 'Next',
                          onPressed: _handleNext,
                          style: ButtonStyle.blueDark,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                ),

                BottomTipBanner(
                  tipText: "Loopy's Tip: What was the key factor in their success?",
                  iconAssetPath: 'assets/images/loopy_icon.png',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionItem({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 80,
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.blueNormal,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
            color: AppColors.blueLight,
          ),
          child: Row(
            children: [
              Image.asset(
                isSelected
                    ? 'assets/icons/Radio_button_select.png'
                    : 'assets/icons/Radio_button_unselect.png',
                height: 24,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: AppFonts.Sub1.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}