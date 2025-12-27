import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/glow_circle_button.dart';
import '../constants/pronunciation_card.dart';
import '../constants/waveform_display.dart';

class PronunciationPracticeScreen extends StatefulWidget {
  const PronunciationPracticeScreen({super.key});

  @override
  State<PronunciationPracticeScreen> createState() => _PronunciationPracticeScreenState();
}

class _PronunciationPracticeScreenState extends State<PronunciationPracticeScreen> {
  bool _isRecording = false;

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
    print('Recording state: $_isRecording');
  }

  void _handlePlay() {
    print('Playing audio for Apple');
  }

  @override
  Widget build(BuildContext context) {
    const double fixedButtonSpacerHeight = 200.0;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Pronunciation Practice',
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),

                  // 1. Pronunciation Card
                  PronunciationCard(
                    word: 'Apple',
                    ipa: 'Ap/pol/l',
                    onPlayPressed: _handlePlay,
                  ),
                  const SizedBox(height: 20),

                  // 2. Dialogue Message Bubble
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightActive,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _isRecording ? 'Listening...' : 'Please speak into the mic to practice pronunciation!',
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 120),

                  // --- FIXED LAYOUT SPACE ---
                  Container(
                    height: fixedButtonSpacerHeight + 15,
                    child: Stack(
                      children: [
                        // Waveform positioned at top with spacing
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Visibility(
                            visible: _isRecording,
                            child: const Column(
                              children: [
                                WaveformDisplay(),
                                SizedBox(height: 30), // Space between waveform and button
                              ],
                            ),
                          ),
                        ),

                        // Microphone Button centered with proper spacing from waveform
                        Positioned(
                          top: _isRecording ? 130 : fixedButtonSpacerHeight / 2, // Adjust position based on recording state
                          left: 0,
                          right: 0,
                          child: Align(
                            alignment: Alignment.center,
                            child: GlowingCircleButton(
                              onTap: _toggleRecording,
                              isRecording: _isRecording,
                            ),
                          ),
                        ),

                        // Loopy Character at bottom right
                        Positioned(
                          right: 20,
                          bottom: -10,
                          child: Image.asset(
                            'assets/images/image 39.png',
                            width: 90,
                            height: 121,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // --- END FIXED LAYOUT SPACE ---

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's Hint: Speak into the mic to start the practice!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}