import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/custom_app_bar.dart';
// Note: CustomButton is not needed since there are no action buttons on this screen.

class TeachBackModeAnsScreen extends StatelessWidget {
  const TeachBackModeAnsScreen({super.key});

  // --- Reusable Content Widgets ---

  // Widget to display the topic title and content (similar to the previous screen's _buildTopicSection)
  Widget _buildTopicSection({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Topic Title
          Text(
            title,
            style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 4),

          // Topic Content/Snippet
          Text(
            content,
            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Widget for displaying the user's submitted response
  Widget _buildUserResponseCard(String responseText) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greyLight, // Light gray background for user text
        borderRadius: BorderRadius.circular(12),
        // Optional subtle border/shadow for depth
      ),
      child: Text(
        responseText,
        style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
      ),
    );
  }

  // Widget for displaying the score and improvement points
  Widget _buildFeedbackCard({required int score, required List<String> improvements}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greenLight, // White background for the score card
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyLight, width: 1), // Subtle border
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Score Header and Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Loopy's Clarity Score",
                style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
              ),
              Text(
                '$score%',
                style: AppFonts.B1.copyWith(color: AppColors.greenNormalActive),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Progress Bar (Simplified implementation)
          LinearProgressIndicator(
            value: score / 100,
            backgroundColor: AppColors.greyLightActive,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.greenNormalActive),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 16),

          // Improvement Section Title
          Text(
            'Points you could improve on',
            style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
          ),
          const SizedBox(height: 8),

          // Improvement List (now outside the green container background)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: improvements.map((point) => Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("• ", style: AppFonts.B1.copyWith(color: AppColors.greyDarker)),
                  Expanded(
                    child: Text(
                      point,
                      style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                    ),
                  ),
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // Mock data for the answer screen
    const String topicTitle = 'Quantum Physics';
    const String topicContent = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.';
    const String userResponse = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vel nunc vel lorem aliquam consequat. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium. Curabitur fringilla, metus ac posuere lacinia, tortor justo gravida ligula, sit amet malesuada elit mi et purus. Donec nec velit ac eros dictum ullamcorper vel non enim.";
    const int clarityScore = 78;
    const List<String> improvementPoints = [
      'Focus on defining the core concept of wave-particle duality more clearly.',
      'Ensure your explanation of observer effect is concise and accurate.',
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Teach Back Mode', // Screen title
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 32, right: 32, top: 10, bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. "Teach Loopy" Header with spacing for the overlapping image
                      const SizedBox(height: 20), // Space for the overlapping Loopy image

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Teach Loopy:',
                            style: AppFonts.H3.copyWith(
                              color: AppColors.blueNormalActive,
                            ),
                          ),
                          const SizedBox(height: 25),
                        ],
                      ),

                      // 2. Topic Card
                      _buildTopicSection(
                        title: topicTitle,
                        content: topicContent,
                      ),

                      // 3. User Response Card
                      _buildUserResponseCard(userResponse),

                      // 4. Feedback Card
                      _buildFeedbackCard(
                        score: clarityScore,
                        improvements: improvementPoints,
                      ),
                    ],
                  ),
                ),

                // Fixed Position Loopy Image that overlaps the Quantum Physics box
                Positioned(
                  top: 20, // Adjust this value to control how much it overlaps
                  right: 32,
                  child: Image.asset(
                    'assets/images/image 47.png', // Assuming this is the asset with the star
                    width: 106,
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),

          // Bottom Tip Banner (No fixed Loopy or buttons at the bottom in this design)
          const BottomTipBanner(
            tipText: "Loopy's Hint: Explaining the concept in your own words helps solidify concepts!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}