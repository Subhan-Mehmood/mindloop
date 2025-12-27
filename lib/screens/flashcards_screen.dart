import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_icon_button.dart';

class FlashCardsScreen extends StatefulWidget {
  const FlashCardsScreen({super.key});

  @override
  State<FlashCardsScreen> createState() => _FlashCardsScreenState();
}

class _FlashCardsScreenState extends State<FlashCardsScreen> {
  bool _showAnswer = false;

  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Lesson Name'),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildProgressContainer(),

                const SizedBox(height: 30),
                _buildQuestionSection(),

                const SizedBox(height: 55),
                if (_showAnswer) _buildAnswerContainer(),
                _buildBottomSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressContainer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side - Centered
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '12',
                  style: AppFonts.H2.copyWith(color: AppColors.greenDark),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Completed',
                  style: AppFonts.B1.copyWith(color: AppColors.greenDarker),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          // Right side - Centered
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '12',
                  style: AppFonts.H2.copyWith(color: AppColors.redDark),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'remaining',
                  style: AppFonts.B1.copyWith(color: AppColors.redDarker),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionSection() {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question 1',
              style: AppFonts.H3.copyWith(color: AppColors.blueDark),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 276,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.blueLightActive,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'question is a question is a question is a question is a question is a question is a question is a question',
                    style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: CustomIconButton(
            onPressed: _toggleAnswer,
            icon: Image.asset(
              'assets/icons/megaphone.png',
              width: 24,
              height: 24,
            ),
            style: ButtonStyle(
              backgroundColor: AppColors.blueNormal,
              hoverBackgroundColor: AppColors.blueNormal,
              disabledBackgroundColor: AppColors.blueNormal,
              borderColor: AppColors.blueNormalActive,
              hoverBorderColor: AppColors.blueNormalActive,
              disabledBorderColor: AppColors.blueNormalActive,
              textColor: AppColors.greyDarker,
              hoverTextColor: AppColors.greyDarker,
              disabledTextColor: AppColors.greyDark,
            ),
            width: 40,
            height: 40,
            tooltip: 'Show Answer',
          ),
        ),
      ],
    );
  }

  Widget _buildAnswerContainer() {
    return Container(
      width: double.infinity,
      height: 71,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueDarkHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          'This is the answer to the question.',
          style: AppFonts.B1.copyWith(color: AppColors.greyLight),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Image.asset(
            'assets/images/Images.png',
            width: 287,
            height: 76,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomIconButton(
              onPressed: () {
              },
              icon: Image.asset(
                'assets/icons/shuffle.png',
                width: 24,
                height: 24,
              ),
              style: ButtonStyle(
                backgroundColor: AppColors.violetLight,
                hoverBackgroundColor: AppColors.violetLight,
                disabledBackgroundColor: AppColors.violetLight,
                borderColor: AppColors.violetNormalActive,
                hoverBorderColor: AppColors.violetNormalActive,
                disabledBorderColor: AppColors.violetNormalActive,
                textColor: AppColors.violetDark,
                hoverTextColor: AppColors.violetDark,
                disabledTextColor: AppColors.violetDark,
              ),
              width: 50,
              height: 50,
              tooltip: 'Violet Action',
            ),

            const SizedBox(width: 20),

            CustomIconButton(
              onPressed: () {
                // Handle second button action
              },
              icon: Image.asset(
                'assets/icons/thumbs-up.png',
                width: 35,
                height: 35,
              ),
              style: ButtonStyle(
                backgroundColor: AppColors.greenLight,
                hoverBackgroundColor: AppColors.greenLightHover,
                disabledBackgroundColor: AppColors.greyLight,
                borderColor: AppColors.greenNormal,
                hoverBorderColor: AppColors.greenNormal,
                disabledBorderColor: AppColors.greenNormal,
                textColor: AppColors.greenDark,
                hoverTextColor: AppColors.greenDark,
                disabledTextColor: AppColors.greenDark,
              ),
              width: 50,
              height: 50,
              tooltip: 'Green Action',
            ),

            const SizedBox(width: 20),

            CustomIconButton(
              onPressed: () {
                // Handle third button action
              },
              icon: Image.asset(
                'assets/icons/thumbs-down.png',
                width: 30,
                height: 30,
              ),
              style: ButtonStyle(
                backgroundColor: AppColors.redLight,
                hoverBackgroundColor: AppColors.redLight,
                disabledBackgroundColor: AppColors.redLight,
                borderColor: AppColors.redNormal,
                hoverBorderColor: AppColors.redNormal,
                disabledBorderColor: AppColors.redNormal,
                textColor: AppColors.redDark,
                hoverTextColor: AppColors.redDark,
                disabledTextColor: AppColors.redDark,
              ),
              width: 50,
              height: 50,
              tooltip: 'Red Action',
            ),
          ],
        ),
      ],
    );
  }
}