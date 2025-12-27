import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_circle_button.dart';
import '../constants/glow_circle_button.dart';
import '../constants/waveform_display.dart';

// --- MAIN SCREEN ---
class DialoguePodcastScreen extends StatefulWidget {
  const DialoguePodcastScreen({super.key});

  @override
  State<DialoguePodcastScreen> createState() => _DialoguePodcastScreenState();
}

class _DialoguePodcastScreenState extends State<DialoguePodcastScreen> {
  bool _isRecording = false; // State to track recording/mic activity

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
    print('Recording state: $_isRecording');
  }

  @override
  Widget build(BuildContext context) {
    // Total space between the message bubble and the button top in the inactive state is 150px
    // Total space for the active state is: 50px (Waveform space below bubble) + 100px (Waveform height) = 150px.
    // We will use a dedicated spacer container to hold this 150px space.

    // Total height of the section between bubble bottom and button center
    const double fixedButtonSpacerHeight = 250.0;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Dialogue Podcast',
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 32),

                  // Loopy Image
                  Image.asset(
                    'assets/images/image 39.png',
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 32),

                  // Dialogue Message Bubble (Fixed Size)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.all(16),
                    // Use alignment properties or constraints if size is critical,
                    // but for text wrapping, letting the content define size is typical.
                    decoration: BoxDecoration(
                      color: AppColors.blueLightActive,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _isRecording ? 'Listening...' : 'Please speak into the mic to start our dialogue podcast!',
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // --- FIXED LAYOUT SPACE TO MAINTAIN BUTTON POSITION ---
                  Container(
                    height: fixedButtonSpacerHeight, // Combined height for inactive/active spacing
                    alignment: Alignment.topCenter, // Align waveform/content to the top of this area
                    child: Column(
                      children: [
                        // Spacer to create the gap between bubble and waveform/button
                        const SizedBox(height: 50),

                        // Conditional Display of Waveform (Visible when recording)
                        Visibility(
                          visible: _isRecording,
                          // WaveformDisplay must have a fixed height (e.g., 100px)
                          child: const WaveformDisplay(),
                        ),

                        // Remaining flexible space to position the button correctly
                        const Spacer(),

                        // Microphone Button with Glow Logic
                        GlowingCircleButton(
                          onTap: _toggleRecording,
                          isRecording: _isRecording,
                        ),
                      ],
                    ),
                  ),
                  // --- END FIXED LAYOUT SPACE ---

                  const SizedBox(height: 50), // Spacing before the bottom banner
                ],
              ),
            ),
          ),

          // Bottom Tip Banner
          const BottomTipBanner(
            tipText: "Loopy's Hint: Speak into the mic to start the podcast!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}