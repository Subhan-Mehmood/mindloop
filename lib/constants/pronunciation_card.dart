import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'custom_button.dart'; // Import your custom button

class PronunciationCard extends StatelessWidget {
  final String word;
  final String ipa;
  final VoidCallback onPlayPressed;

  const PronunciationCard({
    super.key,
    required this.word,
    required this.ipa,
    required this.onPlayPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.violetLight, // Use a light purple color for the card
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Pronunciation Practice',
            style: AppFonts.H3.copyWith(color: AppColors.violetDarker),
          ),
          const SizedBox(height: 12),

          // Word and IPA
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    word,
                    style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ipa,
                    style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
                  ),
                ],
              ),

              // Custom Play Button
              CustomButton(
                text: 'Play',
                onPressed: onPlayPressed,
                style: ButtonStyle.violetDark,
                trailingIcon: Image.asset(
                  'assets/icons/play.png',
                  width: 20,
                  height: 20,
                  color: AppColors.greyLight, // Match the text color
                ),
                width: 100, // Adjust width as needed
                height: 40, // Match your design requirements
              ),
            ],
          ),
        ],
      ),
    );
  }
}