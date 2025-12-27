import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:mindloop_ai/constants/flowchart_widget.dart';

class FlowchartsScreen extends StatefulWidget {
  const FlowchartsScreen({super.key});

  @override
  State<FlowchartsScreen> createState() => _FlowchartsScreenState();
}

class _FlowchartsScreenState extends State<FlowchartsScreen> {
  void _handlePrevious() {
    print('Previous pressed');
  }

  void _handleProcess() {
    // Handle process action
    print('Process pressed');
  }

  void _handleNextLesson() {
    // Handle next lesson action
    print('Next Lesson pressed');
  }

  void _handleResult() {
    // Handle result action
    print('Result pressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Flowcharts'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'Topic Name',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    child: FlowchartWidget(),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        leadingIcon: Image.asset(
                          'assets/icons/Icons-arrow-left.png',
                          width: 24,
                          height: 24,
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
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: 'Next Lesson',
                        onPressed: _handleNextLesson,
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
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          BottomTipBanner(
            tipText: "Loopy's Hint: follow the arrows to understand the flow of the problem",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}