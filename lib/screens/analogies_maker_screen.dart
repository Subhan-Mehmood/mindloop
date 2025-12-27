import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class AnalogiesMakerScreen extends StatefulWidget {
  const AnalogiesMakerScreen({super.key});

  @override
  State<AnalogiesMakerScreen> createState() => _AnalogiesMakerScreenState();
}

class _AnalogiesMakerScreenState extends State<AnalogiesMakerScreen> {
  int? _selectedOption;

  final List<String> _analogyOptions = [
    'Analogies option 1',
    'Analogies option 2',
    'Analogies option 3',
    'Analogies option 4',
  ];

  void _handleGenerateNew() {
    // Handle generate new action
    setState(() {
      _selectedOption = null;
    });
    print('Generate New pressed');
  }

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
      appBar: const CustomAppBar(title: 'Analogies Maker'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Center(
                    child: Container(
                      width: 196, // Fixed width instead of double.infinity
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
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                      'Question is question is question is question is question is question is question is question is question ______',
                      style: AppFonts.Sub1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  const SizedBox(height: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Column(
                        children: _analogyOptions.asMap().entries.map((entry) {
                          final index = entry.key;
                          final option = entry.value;
                          final isSelected = _selectedOption == index;

                          return GestureDetector(
                            onTap: () => _handleOptionSelect(index),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 24),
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
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/image 42.png',
                  width: 80,
                  height: 120,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 160,
                        child: CustomButton(
                          leadingIcon: Image.asset(
                            'assets/icons/sparkles.png',
                            width: 24,
                            height: 24,
                            color: AppColors.violetDark,
                          ),
                          text: 'Next Question',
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
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: 100,
                        child: CustomButton(
                          text: 'Next',
                          onPressed: _handleGenerate,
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
                          trailingIcon: Image.asset(
                            'assets/icons/Icons-arrow-right.png',
                            width: 24,
                            height: 24,
                            color: AppColors.blueDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          BottomTipBanner(
            tipText: "Loopy's Tip: Easiest way to remember a concept is to compare it to something!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}