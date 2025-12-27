import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class QuizShortAnswerScreen extends StatefulWidget {
  const QuizShortAnswerScreen({super.key});

  @override
  State<QuizShortAnswerScreen> createState() => _QuizShortAnswerScreenState();
}

class _QuizShortAnswerScreenState extends State<QuizShortAnswerScreen> {
  String? _selectedAnswer;

  void _handleBreakdownConcepts() {
    print('Breakdown concepts with Loopy button tapped');
  }
  Widget _buildAnswerContainer() {
    return Container(
      width: double.infinity,
      height: 252,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.greyLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'write down your answer',
            style: AppFonts.H3.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBreakdownButton() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.blueNormal,
            AppColors.blueDark,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        onPressed: _handleBreakdownConcepts,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/image_109.png',
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 8),
            Text(
              'Breakdown concept with Loopy',
              style: AppFonts.B1.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data
    const String questionText = 'Question is question is question is question is question is question is question is question is question';

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Quiz',
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40),
                    Text(
                      'Question 1',
                      style: AppFonts.H2.copyWith(color: AppColors.blueDark),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      questionText,
                      style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                    ),
                    const SizedBox(height: 40),
                    _buildAnswerContainer(),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 96,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 70),
                            child: CustomButton(
                              text: 'Next',
                              onPressed: () {
                                // Navigator.pushNamed(context, AppRoutes.placement_question2);
                              },
                              width: 120,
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
                              trailingIcon: Image.asset(
                                'assets/icons/Icons-arrow-right.png',
                                width: 24,
                                height: 24,
                                color: AppColors.blueDark,
                              ),
                            ),
                          ),
                        ),
                        Image.asset(
                          'assets/images/image 67.png',
                          width: 197,
                          height: 232,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}