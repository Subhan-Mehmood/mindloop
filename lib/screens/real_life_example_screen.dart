import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class RealWorldApplicationScreen extends StatefulWidget {
  const RealWorldApplicationScreen({super.key});

  @override
  State<RealWorldApplicationScreen> createState() => _RealWorldApplicationScreenState();
}

class _RealWorldApplicationScreenState extends State<RealWorldApplicationScreen> {
  void _handlePrevious() {
    Navigator.pop(context);
  }

  void _handleNextLesson() {
    // Handle next lesson button action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Real World Application'),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/realworldapp.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Spacer(),

                      _buildLoopyWithSpeechBubble(),

                      const SizedBox(height: 32),

                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              text: 'Previous',
                              onPressed: _handlePrevious,
                              style: ButtonStyle.blueLight,
                              leadingIcon: Image.asset(
                                'assets/icons/Icons-arrow-left.png',
                                width: 24,
                                height: 24,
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
                                width: 24,
                                height: 24,
                                color: AppColors.greyDarker,
                              ),
                              height: 40,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              BottomTipBanner(
                tipText: 'physics is used to create a lot of amazing structures around us!',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoopyWithSpeechBubble() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.blueLightHover,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
                bottomLeft: Radius.circular(24),
              ),
            ),
            child: Text(
              'these cables distribute tension',
              style: AppFonts.B1.copyWith(
                color: AppColors.greyDarker,
              ),
            ),
          ),
        ),

        const SizedBox(width: 4),

        Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Image.asset(
            'assets/images/image 101.png',
            width: 100,
            height: 120,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}