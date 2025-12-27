import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class QuizTrueFalseScreen extends StatefulWidget {
  const QuizTrueFalseScreen({super.key});

  @override
  State<QuizTrueFalseScreen> createState() => _QuizTrueFalseScreenState();
}

class _QuizTrueFalseScreenState extends State<QuizTrueFalseScreen> {
  String? _selectedAnswer;

  void _handleBreakdownConcepts() {
    print('Breakdown concepts with Loopy button tapped');
  }

  void _handleEndQuiz() {
    print('End Quiz button tapped');
    // Logic to finalize and submit the quiz
  }

  void _handleTrueSelected() {
    setState(() {
      _selectedAnswer = 'True';
      print('Selected Answer: True');
    });
  }

  void _handleFalseSelected() {
    setState(() {
      _selectedAnswer = 'False';
      print('Selected Answer: False');
    });
  }

  Widget _buildAnswerCard({
    required String label,
    required bool isTrueOption,
    required String iconAsset,
    required VoidCallback onPressed,
    required ButtonStyle buttonStyle,
    required Icon icon,
  }) {
    final bool isSelected = _selectedAnswer == label;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isTrueOption ? AppColors.greenLightHover : AppColors.redLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? (isTrueOption ? AppColors.greenNormal : AppColors.redNormal)
                : AppColors.greyLight,
            width: isSelected ? 3 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconAsset,
              width: 112,
              height: 130,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 15),

            CustomButton(
              text: label,
              onPressed: onPressed,
              leadingIcon: icon,
              style: buttonStyle,
              height: 40,
              width: double.infinity,
            ),
          ],
        ),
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
    const String questionText = 'Question is question is question is question is question is question is question is question is question';
    const String falseIcon = 'assets/images/image 43.png';
    const String trueIcon = 'assets/images/image 137.png';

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
                    const SizedBox(height: 100),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAnswerCard(
                          label: 'False',
                          icon: Icon(Icons.cancel, color: AppColors.redLightHover,),
                          isTrueOption: false,
                          iconAsset: falseIcon,
                          onPressed: _handleFalseSelected,
                          buttonStyle: ButtonStyle.redDark,
                        ),
                        const SizedBox(width: 20),
                        // True Card
                        _buildAnswerCard(
                          label: 'True',
                          isTrueOption: true,
                          icon: Icon(Icons.check, color: AppColors.greyLightHover,),
                          iconAsset: trueIcon,
                          onPressed: _handleTrueSelected,
                          buttonStyle: ButtonStyle.greenDark,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // End Quiz Button (Secondary Action)
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomButton(
                        text: "End Quiz",
                        onPressed: (){},
                        style: ButtonStyle.redLight,
                        height: 40,

                        width: 91,
                      ),
                      ),

                  ],
                ),
              ),
            ),

            // --- FIXED BOTTOM BUTTON ---
            _buildBreakdownButton(),
          ],
        ),
      ),
    );
  }
}