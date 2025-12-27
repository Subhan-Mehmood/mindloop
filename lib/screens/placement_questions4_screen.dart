import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/app_routes.dart';
import '../constants/custom_button.dart';

class PlacementQuestions4Screen extends StatefulWidget {
  const PlacementQuestions4Screen({super.key});

  @override
  State<PlacementQuestions4Screen> createState() => _PlacementQuestions4ScreenState();
}

class _PlacementQuestions4ScreenState extends State<PlacementQuestions4Screen> {
  int? _selectedAnswer;
  final List<String> _answers = [
    'Answer option 1',
    'Answer option 2',
    'Answer option 3',
    'Answer option 4',
  ];

  void _navigateToNextScreen() {
    if (_selectedAnswer != null) {
      Navigator.pushNamed(context, AppRoutes.success);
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
                child: Image.asset(
                  'assets/images/Frame 17.png',
                  width: 196,
                  height: 6,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 40),
              Text(
                'Question 4',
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
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10, left: 23), // Added left padding to push Finish button right
                          child: CustomButton(
                            text: 'Finish!',
                            onPressed: _selectedAnswer != null
                                ? _navigateToNextScreen
                                : () {},
                            style: _selectedAnswer != null
                                ? ButtonStyle (
                              backgroundColor: AppColors.blueNormal,
                              hoverBackgroundColor: AppColors.blueNormal,
                              disabledBackgroundColor: AppColors.blueNormal,
                              borderColor: AppColors.blueNormalActive,
                              hoverBorderColor: AppColors.blueNormalActive,
                              disabledBorderColor: AppColors.blueNormalActive,
                              textColor: AppColors.greyDarker,
                              hoverTextColor: AppColors.greyDarker,
                              disabledTextColor: AppColors.greyDarker,
                            )
                                : ButtonStyle(
                              backgroundColor: AppColors.greyNormal,
                              hoverBackgroundColor: AppColors.greyNormal,
                              disabledBackgroundColor: AppColors.greyNormal,
                              borderColor: AppColors.greyNormalActive,
                              hoverBorderColor: AppColors.greyNormalActive,
                              disabledBorderColor: AppColors.greyNormalActive,
                              textColor: AppColors.greyLight,
                              hoverTextColor: AppColors.greyLight,
                              disabledTextColor: AppColors.greyLight,
                            ),
                            width: 73,
                            height: 40,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 70),
                          child: CustomButton(
                            text: 'Back',
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.placement_question3);
                            },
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
                            leadingIcon: Image.asset(
                              'assets/icons/Icons-arrow-left.png',
                              width: 24,
                              height: 24,
                              color: AppColors.blueDark,
                            ),
                            width: 96,
                            height: 40,
                          ),
                        ),
                      ],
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
          width: double.infinity,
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