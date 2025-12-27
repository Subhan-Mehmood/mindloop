import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class ChallengeBuilderScreen extends StatefulWidget {
  const ChallengeBuilderScreen({super.key});

  @override
  State<ChallengeBuilderScreen> createState() => _ChallengeBuilderScreenState();
}

class _ChallengeBuilderScreenState extends State<ChallengeBuilderScreen> {
  final TextEditingController _questionController = TextEditingController();
  final List<TextEditingController> _answerControllers = [
    TextEditingController(text: 'Answer option 1'),
    TextEditingController(text: 'Answer option 1'),
    TextEditingController(text: 'Answer option 1'),
  ];

  void _addNewAnswerOption() {
    setState(() {
      _answerControllers.add(TextEditingController(text: ''));
    });
  }

  void _removeAnswerOption(int index) {
    setState(() {
      if (_answerControllers.length > 1) {
        _answerControllers[index].dispose();
        _answerControllers.removeAt(index);
      }
    });
  }

  void _handleNextQuestion() {
    // Handle next question action
    print('Next Question pressed');
  }

  void _handleSave() {
    // Handle save action
    final question = _questionController.text.trim();
    final answers = _answerControllers.map((controller) => controller.text.trim()).toList();
    print('Question: $question');
    print('Answers: $answers');
  }

  @override
  void dispose() {
    _questionController.dispose();
    for (var controller in _answerControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Challenge Builder'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Build Your Question',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.greyLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _questionController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                        hintText: 'Type a detailed question...',
                        hintStyle: AppFonts.B1.copyWith(
                          color: AppColors.greyDark,
                        ),
                      ),
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  Text(
                    'Build Your Answers',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Answer Options List with Delete Icons
                  Column(
                    children: _answerControllers.asMap().entries.map((entry) {
                      final index = entry.key;
                      final controller = entry.value;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: TextField(
                          controller: controller,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.blueLightActive,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            hintText: 'Answer option ${index + 1}',
                            hintStyle: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                            suffixIcon: _answerControllers.length > 1
                                ? Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: GestureDetector(
                                onTap: () => _removeAnswerOption(index),
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  child: Center(
                                    child: Image.asset(
                                      'assets/icons/minus-sign.png',
                                      width: 16,
                                      height: 16,
                                      color: AppColors.greyDarker,
                                    ),
                                  ),
                                ),
                              ),
                            )
                                : null,
                          ),
                          style: AppFonts.B1.copyWith(
                            color: AppColors.greyDarker,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                        color: AppColors.blueLight,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: AppColors.blueNormal,
                            width: 1
                        )
                    ),
                    child: TextButton(
                      onPressed: _addNewAnswerOption,
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              'New Answer Option',
                              style: AppFonts.B1.copyWith(
                                color: AppColors.greyDarker,
                              ),
                            ),
                          ),
                          Image.asset(
                            'assets/icons/plus-sign.png',
                            width: 24,
                            height: 24,
                          ),
                        ],
                      ),
                    ),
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
                  'assets/images/image 117.png',
                  width: 80,
                  height: 100,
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
                          text: 'Next Question',
                          onPressed: _handleNextQuestion,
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
                          trailingIcon: Image.asset(
                            'assets/icons/Icons-arrow-right.png',
                            width: 24,
                            height: 24,
                            color: AppColors.greyDarker,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: 60,
                        child: CustomButton(
                          text: 'Save',
                          onPressed: _handleSave,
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
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Bottom tip banner
          BottomTipBanner(
            tipText: "Loopy's Hint: Make a set of questions to test yourself! It's a great concept clearer!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}