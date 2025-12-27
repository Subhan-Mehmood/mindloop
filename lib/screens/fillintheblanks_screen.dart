import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class FillintheblanksScreen extends StatefulWidget {
  const FillintheblanksScreen({super.key});

  @override
  State<FillintheblanksScreen> createState() => _FillintheblanksScreenState();
}

class _FillintheblanksScreenState extends State<FillintheblanksScreen> {
  final TextEditingController _responseController = TextEditingController();

  void _handlePrevious() {
    // Handle previous action
    print('Previous pressed');
  }

  void _handleNextQuestion() {
    setState(() {});
    print('Next Question pressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Fill in the Blanks'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  Text(
                    'Question 1',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Question is question is __________question is question is question is question is question is question is question',
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.greyDarker,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.greyLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _responseController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                        hintText: 'write down your answer',
                      ),
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/image 42.png',
                  width: 120,
                  height: 120,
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