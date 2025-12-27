import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import 'package:mindloop_ai/constants/custom_button.dart';

class CommunityMarketplaceScreen extends StatelessWidget {
  const CommunityMarketplaceScreen({super.key});

  void _handleDownload() {
    print('Download button tapped');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Community Marketplace'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return _buildMarketplaceItem(
                        title: _getTitle(index),
                        frameAsset: 'assets/images/Frame 168.png',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          BottomTipBanner(
            tipText: "Loopy's says: Share key takeaways and\nhelp each other grow!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }

  Widget _buildMarketplaceItem({
    required String title,
    required String frameAsset,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.blueLightActive,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(frameAsset),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: AppFonts.LabelH.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: 'Download',
              onPressed: _handleDownload,
              style: ButtonStyle.blueLight,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }

  String _getTitle(int index) {
    final titles = [
      'Maths Course',
      'Maths Course',
      'Maths Course',
      'Maths Course',
      'Maths Course',
      'Maths Course',
    ];
    return titles[index % titles.length];
  }
}