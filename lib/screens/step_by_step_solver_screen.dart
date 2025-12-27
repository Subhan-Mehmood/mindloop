import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class StepByStepSolverScreen extends StatelessWidget {
  const StepByStepSolverScreen({super.key});

  void _handlePrevious() {
    print('Previous button tapped');
  }

  void _handleNextLesson() {
    print('Next Lesson button tapped');
  }

  void _handleBreakdownConcepts() {
    print('Breakdown concepts with Loopy button tapped');
  }
  Widget _buildContentCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Solve for X',
            style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 8),
          Text(
            '2x + 5 = 15',
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Steps:',
                  style: AppFonts.Sub1.copyWith(color: AppColors.redNormalActive),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.all(2),
                    margin: EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildStepItem('subtract 5 from 1.5 = 10')
                ),
                Container(
                    padding: EdgeInsets.all(2),
                  margin: EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildStepItem('divide 10 by 2 = 5')),
                Container(
                    padding: EdgeInsets.all(2),
                  margin: EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildStepItem('Solution is 5')),
              ],
            ),
          ),

          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Solution:',
                  style: AppFonts.Sub1.copyWith(color: AppColors.redNormalActive),
                ),
                const SizedBox(height: 8),
                Container(
                    padding: EdgeInsets.all(2),
                    margin: EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildStepItem('x = 5')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2.0, left: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ", style: AppFonts.B1.copyWith(color: AppColors.greyDarker, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double currentProgress = 0.34;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Step-by-Step Solver',
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: EdgeInsets.fromLTRB(24, 25,0,5),
            child: Text(
              "Math Problem",
              style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildContentCard(),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Progress', style: AppFonts.B1.copyWith(color: AppColors.greyDarker)),
                    Text('${(currentProgress * 100).toInt()}%', style: AppFonts.B1.copyWith(color: AppColors.blueNormalActive)),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: currentProgress,
                  backgroundColor: AppColors.greyLight,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.blueNormal),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Previous',
                        onPressed: _handlePrevious,
                        style: ButtonStyle.blueLight,
                        leadingIcon: Image.asset(
                          'assets/icons/Icons-arrow-left.png',
                          width: 16,
                          height: 16,
                          color: AppColors.blueDark,
                        ),
                        height: 40,
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      child: CustomButton(
                        text: 'Next Lesson',
                        onPressed: _handleNextLesson,
                        style: ButtonStyle.blueDark,
                        trailingIcon: Image.asset(
                          'assets/icons/Icons-arrow-right.png',
                          width: 16,
                          height: 16,
                          color: AppColors.greyDarker,
                        ),
                        height: 40,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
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
                          'Breakdown concepts with Loopy',
                          style: AppFonts.B1.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}