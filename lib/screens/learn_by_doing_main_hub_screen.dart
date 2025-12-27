import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart'; // Assuming CustomButton is used for 'Continue Learning'

class LearnByDoingMainHubScreen extends StatelessWidget {
  const LearnByDoingMainHubScreen({super.key});

  void _handleContinueLearning() {
    print('Continue Learning button tapped.');
    // Implement navigation to the next screen or recommended lesson
  }

  void _handleSimulationTap(String title) {
    print('$title simulation tapped.');
    // Implement navigation to the specific simulation screen
  }

  // Data structure for the simulation grid tiles
  final List<Map<String, dynamic>> _simulationCategories = const [
    {'title': 'Science Simulations', 'color': AppColors.violetLightActive},
    {'title': 'Coding Simulations', 'color': AppColors.redLightActive},
    {'title': 'Math Sandboxes', 'color': AppColors.blueLightActive},
    {'title': 'Language Roleplay', 'color': AppColors.greenLightActive},
    {'title': 'Business Simulations', 'color': AppColors.yellowLightActive},
    {'title': 'Life Skills Practice', 'color': AppColors.violetLightActive}, // Adjusted color for contrast/variety
  ];

  // Widget for a single simulation tile in the grid
  Widget _buildSimulationTile(String title, Color color) {
    return InkWell(
      onTap: () => _handleSimulationTap(title),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 0,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: AppFonts.LabelH.copyWith(
              color: AppColors.greyDarkActive,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  // Widget for Loopy's welcome message
  Widget _buildWelcomeMessage() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Loopy Character Image
          Column(
            children: [
              SizedBox(height: 50,),
              Image.asset(
                'assets/images/image 37.png', // Placeholder asset
                width: 130,
                height: 150,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(width: 5),
          // Chat Bubble Style Text
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                color: AppColors.blueLightHover,
                borderRadius: BorderRadius.circular(12).copyWith(bottomLeft: const Radius.circular(0)),
              ),
              child: Text(
                'Hello! Learn by experiencing and practice real life examples.',
                style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: 'Learn By Doing',
      ),
      body: Column(
        children: [
          // --- Scrollable Content Area ---
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWelcomeMessage(),
                  const SizedBox(height: 20),

                  // Simulation Grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(), // Important for SingleChildScrollView nesting
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.0, // Make tiles square
                      ),
                      itemCount: _simulationCategories.length,
                      itemBuilder: (context, index) {
                        final item = _simulationCategories[index];
                        return _buildSimulationTile(item['title'] as String, item['color'] as Color);
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // --- Fixed Bottom Button ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: CustomButton(
              text: 'Continue Learning',
              onPressed: _handleContinueLearning,
              style: ButtonStyle.blueDark, // Assuming this style matches the purple/blue outline in the design
              height: 40,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}