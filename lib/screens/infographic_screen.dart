import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';
import '../constants/infographic_widget.dart';

class InfographicScreen extends StatefulWidget {
  const InfographicScreen({super.key});

  @override
  State<InfographicScreen> createState() => _InfographicScreenState();
}

class _InfographicScreenState extends State<InfographicScreen> {
  int _currentCardIndex = 0;
  final List<Map<String, dynamic>> _cards = [
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
    {
      'title': 'Evaporation',
      'description': 'Evaporation is the process where liquid turns into vapor or gas.',
      'iconPath': 'assets/icons/star.png',
      'color': AppColors.violetLight,
      'iconColor': AppColors.violetNormalActive,
    },
  ];

  void _handleNextCard(int cardIndex) {
    if (_currentCardIndex < _cards.length - 1) {
      setState(() {
        _currentCardIndex++;
      });
    }
  }

  void _handlePrevious() {
    Navigator.pop(context);
  }

  void _handleNextLesson() {
    // Handle next lesson button action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Infographic'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Topic Name',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),

                  ProgressiveCardsWidget(
                    cards: _cards,
                    currentCardIndex: _currentCardIndex,
                    onCardTap: _handleNextCard,
                  ),

                  // Add extra space at the bottom of scrollable content
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          Container(
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  height: 120,
                  child: Stack(
                    children: [
                      // Background Image - made bigger
                      Positioned(
                        bottom: 0,
                        child: Image.asset(
                          'assets/images/image 117.png',
                          width: 180, // Increased width
                          height: 120, // Increased height
                          fit: BoxFit.contain,
                        ),
                      ),
                      // Button positioned at the right
                      Positioned(
                        right: 24,
                        bottom: 16,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.4, // Adjust width as needed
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
                      ),
                    ],
                  ),
                ),

                // Fixed Tip Banner
                BottomTipBanner(
                  tipText: 'physics is used to create a lot of amazing structures around us!',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}