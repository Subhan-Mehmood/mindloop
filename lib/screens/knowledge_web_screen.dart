import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class KnowledgeWebScreen extends StatefulWidget {
  const KnowledgeWebScreen({super.key});

  @override
  State<KnowledgeWebScreen> createState() => _KnowledgeWebScreenState();
}

class _KnowledgeWebScreenState extends State<KnowledgeWebScreen> {
  final KnowledgeWebData _webData = _createSampleWebData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Knowledge Web'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Text(
                    _webData.title,
                    style: AppFonts.H2.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.greyLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.greyLightHover,
                        width: 1,
                      ),
                    ),
                    child: _buildKnowledgeWeb(_webData),
                  ),
                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.blueLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'About This Knowledge Web',
                          style: AppFonts.Sub1.copyWith(
                            color: AppColors.blueNormalActive,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _webData.description,
                          style: AppFonts.B1.copyWith(
                            color: AppColors.greyDarker,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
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

  Widget _buildKnowledgeWeb(KnowledgeWebData data) {
    return Column(
      children: [
        _buildCentralNode(data.centralNode),
        const SizedBox(height: 40),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildMainBranch(data.mainBranches[0], Alignment.centerRight),
            _buildMainBranch(data.mainBranches[1], Alignment.centerLeft),
          ],
        ),
      ],
    );
  }

  Widget _buildCentralNode(WebNode node) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLightActive,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        node.title,
        style: AppFonts.H3.copyWith(
          color: AppColors.greyDarker,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildMainBranch(MainBranch branch, Alignment alignment) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.redLightActive,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            branch.title,
            style: AppFonts.Sub1.copyWith(
              color: AppColors.greyDarker,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Image.asset(
            alignment == Alignment.centerRight
                ? 'assets/icons/Icons-arrow-left.png'  // Replace with your left arrow asset
                : 'assets/icons/Icons-arrow-right.png', // Replace with your right arrow asset
            width: 24,
            height: 24,
            color: AppColors.greyDark,
          ),
        ),

        Column(
          children: branch.subBranches.map((subBranch) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.greenLightActive,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  subBranch.title,
                  style: AppFonts.B1.copyWith(
                    color: AppColors.greyDarker,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Sample data creation - This will be replaced with backend API call
  static KnowledgeWebData _createSampleWebData() {
    return KnowledgeWebData(
      title: 'Photosynthesis Process',
      description: 'This knowledge web shows how plants convert light energy into chemical energy through photosynthesis. Follow the connections to understand each step of the process.',
      centralNode: WebNode(
        title: 'Photosynthesis',
        description: 'Process by which plants convert light energy to chemical energy',
      ),
      mainBranches: [
        MainBranch(
          title: 'Inputs',
          subBranches: [
            WebNode(title: 'Sunlight', description: 'Light energy from the sun'),
            WebNode(title: 'Water', description: 'Absorbed through roots'),
            WebNode(title: 'CO₂', description: 'Carbon dioxide from air'),
          ],
        ),
        MainBranch(
          title: 'Outputs',
          subBranches: [
            WebNode(title: 'Glucose', description: 'Sugar for plant energy'),
            WebNode(title: 'Oxygen', description: 'Released into atmosphere'),
          ],
        ),
      ],
    );
  }
}

// Data Models - These will match your backend structure
class KnowledgeWebData {
  final String title;
  final String description;
  final WebNode centralNode;
  final List<MainBranch> mainBranches;

  const KnowledgeWebData({
    required this.title,
    required this.description,
    required this.centralNode,
    required this.mainBranches,
  });
}

class WebNode {
  final String title;
  final String description;

  const WebNode({
    required this.title,
    required this.description,
  });
}

class MainBranch {
  final String title;
  final List<WebNode> subBranches;

  const MainBranch({
    required this.title,
    required this.subBranches,
  });
}