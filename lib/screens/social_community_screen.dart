import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';

class SocialCommunityScreen extends StatelessWidget {
  const SocialCommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Social & Community'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            _buildAchievementContainer(
              badgeName: 'Badge 1',
              description: 'Some detail about how they got the badge',
            ),
            const SizedBox(height: 16),
            _buildAchievementContainer(
              badgeName: 'Badge 1',
              description: 'Some detail about how they got the badge',
            ),
            const SizedBox(height: 24),
            _buildStudyRoomsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementContainer({
    required String badgeName,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.violetLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Share Latest Achievement',
                style: AppFonts.Sub1.copyWith(
                  color: AppColors.greyDarker,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'assets/icons/share.png',
                width: 24,
                height: 24,
                color: AppColors.greyDarker,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/treasure.png', width: 48, height: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badgeName,
                      style: AppFonts.Sub1.copyWith(
                        color: AppColors.violetDarker,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: AppFonts.B1.copyWith(
                        color: AppColors.violetDarker,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStudyRoomsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: 50,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.blueDarker,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Study Rooms',
                style: AppFonts.Label.copyWith(
                  color: AppColors.yellowLightHover,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            _buildStudyRoomItem(roomName: 'Study room name', userName: 'Jon'),
            const SizedBox(height: 8),
            _buildStudyRoomItem(roomName: 'Study room name', userName: 'Jon'),
            const SizedBox(height: 8),
            _buildStudyRoomItem(roomName: 'Study room name', userName: 'Jon'),
            const SizedBox(height: 8),
            _buildStudyRoomItem(roomName: 'Study room name', userName: 'Jon'),
          ],
        ),
      ],
    );
  }

  Widget _buildStudyRoomItem({
    required String roomName,
    required String userName,
  }) {
    return Container(
      width: double.infinity,
      height: 59,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 35,
            child: Center(
              child: Image.asset(
                'assets/images/plant.png',
                width: 32,
                height: 32,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  roomName,
                  style: AppFonts.B1.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              // Handle join room
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                'Join',
                style: AppFonts.Navbar.copyWith(
                  color: AppColors.blueDark,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
