import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class QuizMcqsScreen extends StatefulWidget {
  const QuizMcqsScreen({super.key});

  @override
  State<QuizMcqsScreen> createState() => _QuizMcqsScreenState();
}

class _QuizMcqsScreenState extends State<QuizMcqsScreen> {
  int? _selectedAnswer;
  final List<String> _answers = [
    'Answer option 1',
    'Answer option 2',
    'Answer option 3',
    'Answer option 4',
  ];

  void _goToNextScreen() {
    if (_selectedAnswer != null) {
      print('Selected answer: ${_selectedAnswer! + 1}');
      Navigator.pushNamed(context, AppRoutes.placement_question2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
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
              const SizedBox(height: 40),
              Text(
                'Question 1',
                style: AppFonts.H3.copyWith(color: AppColors.blueDark),
              ),
              const SizedBox(height: 25),
              Text(
                'Question is question is question is question is question is question is question is question',
                style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
              ),
              const SizedBox(height: 44),
              Column(
                children: List.generate(_answers.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 26),
                    child: _buildAnswerOption(_answers[index], index),
                  );
                }),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Image.asset(
                    'assets/images/image 42.png',
                    width: 176,
                    height: 237,
                    fit: BoxFit.contain,
                  ),
                  Container(
                    width: 96,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 70),
                      child: CustomButton( // Removed right: 20 padding
                        text: 'Next',
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.placement_question2);
                        },
                        width: 120, // Changed from 96 to 120 to match container
                        height: 40,
                        style: ButtonStyle (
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
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerOption(String text, int index) {
    bool isSelected = _selectedAnswer == index;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedAnswer = index;
          });
        },
        child: Container(
          width: double.infinity, // This is fine now with proper parent constraints
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              Text(
                text,
                style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
              ),
            ],
          ),
        ),
      ),
    );
  }
}