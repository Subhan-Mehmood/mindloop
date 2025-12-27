import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

import '../constants/custom_button.dart';

class GroupStudyRoomsScreen extends StatelessWidget {
  const GroupStudyRoomsScreen({super.key});

  void _handleAddNewNotes() {
    print('Previous button tapped');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Group Study Rooms'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  _buildPlayerContainer(
                    playerName: 'Player 1',
                    subject: 'Studying Maths: Lesson 1',
                    duration: '1 hr 20 min',
                  ),
                  const SizedBox(height: 12),

                  _buildPlayerContainer(
                    playerName: 'Player 1',
                    subject: 'Studying Maths: Lesson 1',
                    duration: '1 hr 20 min',
                  ),
                  const SizedBox(height: 12),

                  _buildPlayerContainer(
                    playerName: 'Player 1',
                    subject: 'Studying Maths: Lesson 1',
                    duration: '1 hr 20 min',
                  ),
                  const SizedBox(height: 12),

                  _buildPlayerContainer(
                    playerName: 'Player 1',
                    subject: 'Studying Maths: Lesson 1',
                    duration: '1 hr 20 min',
                  ),
                  const SizedBox(height: 60),

                  _buildSharedNotesSection(),
                  const SizedBox(height: 32),

                  _buildAddNewNotesButton(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          BottomTipBanner(
            tipText: "Loopy's says: Share key takeaways and help each other grow!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerContainer({
    required String playerName,
    required String subject,
    required String duration,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.blueLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset('assets/images/Loopy 7.png',
                width: 24,
                height: 24,
              )
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  playerName,
                  style: AppFonts.Sub1.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subject,
                  style: AppFonts.Label.copyWith(
                    color: AppColors.greyDarker,
                  ),
                ),
              ],
            ),
          ),
          Text(
            duration,
            style: AppFonts.Navbar.copyWith(
              color: AppColors.blueDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSharedNotesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // "Shared Notes" text inside the same container
          Text(
            'Shared Notes',
            style: AppFonts.H3.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vel nunc vel Lorem aliquam consequat.',
            style: AppFonts.B1.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddNewNotesButton() {
    return SizedBox(
      width: double.infinity,
      child: CustomButton(
        text: 'Add New Notes',
        onPressed: _handleAddNewNotes,
        style: ButtonStyle.violetLight,
        leadingIcon: Image.asset(
          'assets/icons/plus-sign.png',
          width: 24,
          height: 24,
          color: AppColors.violetDark,
        ),
      ),
    );
  }
}