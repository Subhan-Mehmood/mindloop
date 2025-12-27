import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class PeerChallengeScreen extends StatelessWidget {
  const PeerChallengeScreen({super.key});

  void _handleAccept() {
    print('Accept button tapped. Starting quiz battle!');
    // Implement logic to start the quiz/battle
  }

  void _handleReject() {
    print('Reject button tapped. Declining challenge.');
    // Implement logic to decline the challenge
  }

  // Widget for the main challenge message and image
  Widget _buildChallengeContent({
    required String challengerName,
    required String assetPath,
  }) {
    return Container(
      padding: const EdgeInsets.only(top: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Background Image with Loopy Character
          Stack(
            alignment: Alignment.center,
            children: [
              // Background Image
              Image.asset(
                'assets/images/Rectangle 3.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              // Loopy Character Image (Centered on background)
              Image.asset(
                assetPath,
                width: 220,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Challenge Text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Text(
              '$challengerName Challenged You To A Quiz Battle!',
              style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mock Data
    const String challengerName = 'Sarah';
    const String loopyAsset = 'assets/images/image 37.png';

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Peer Challenges',
      ),
      body: Stack(
        children: [
          // --- Scrollable Content Area ---
          Container(
            padding: EdgeInsets.only(bottom: 0),
            child: Column(
              children: [
                _buildChallengeContent(
                  challengerName: challengerName,
                  assetPath: loopyAsset,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),

                  child: Column(
                    children: [
                      CustomButton(
                        text: 'Accept',
                        onPressed: _handleAccept,
                        style: ButtonStyle.greenLight,
                        leadingIcon: Icon(
                          Icons.check,
                          color: AppColors.greenNormal,
                          size: 24,
                        ),
                        height: 40,
                        width: double.infinity,
                      ),
                      const SizedBox(height: 12),

                      // Reject Button
                      CustomButton(
                        text: 'Reject',
                        onPressed: _handleReject,
                        style: ButtonStyle.redLight,
                        leadingIcon: Icon(
                          Icons.close,
                          color: AppColors.redNormal,
                          size: 24,
                        ),
                        height: 40,
                        width: double.infinity,
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),

              ],
            ),
          ),

          // --- Fixed Bottom Tip Banner ---
          const Align(
            alignment: Alignment.bottomCenter,
            child: BottomTipBanner(
              tipText: "Loopy's says: Share key takeaways and help each other grow!",
              iconAssetPath: 'assets/images/loopy_icon.png',
            ),
          ),
        ],
      ),
    );
  }
}