import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';

class LearningPlaylistScreen extends StatelessWidget {
  const LearningPlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Learning Playlist'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBlueTag(),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  _buildSearchBar(),
                  const SizedBox(height: 30),
                  _buildPlaylistItems(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlueTag() {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.blueDarker,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Study Playlist',
            style: AppFonts.H3.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '58 added songs',
            style: AppFonts.Label.copyWith(
                color: AppColors.greyLight
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.greyLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search playlist...',
                hintStyle: AppFonts.B1.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
              style: AppFonts.B1.copyWith(
                color: AppColors.greyDarker,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Image.asset(
            'assets/icons/search.png',
            width: 24,
            height: 24,
            color: AppColors.greyDarker,
          ),
        ],
      ),
    );
  }

  Widget _buildPlaylistItems() {
    final List<PlaylistItem> playlistItems = [
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Introduction to Calculus',
        subtitle: 'Mathematics Fundamentals',
        time: '15:30',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Organic Chemistry Basics',
        subtitle: 'Science Series',
        time: '22:45',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Spanish Vocabulary',
        subtitle: 'Language Learning',
        time: '08:15',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'World History Timeline',
        subtitle: 'Social Studies',
        time: '45:20',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Physics Equations',
        subtitle: 'Problem Solving',
        time: '18:30',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Introduction to Calculus',
        subtitle: 'Mathematics Fundamentals',
        time: '15:30',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Organic Chemistry Basics',
        subtitle: 'Science Series',
        time: '22:45',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Spanish Vocabulary',
        subtitle: 'Language Learning',
        time: '08:15',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'World History Timeline',
        subtitle: 'Social Studies',
        time: '45:20',
      ),
      PlaylistItem(
        icon: 'assets/icons/Frame 298.png',
        title: 'Physics Equations',
        subtitle: 'Problem Solving',
        time: '18:30',
      ),
    ];

    return Column(
      children: playlistItems.map((item) => _buildPlaylistItem(item)).toList(),
    );
  }

  Widget _buildPlaylistItem(PlaylistItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            child: Image.asset(
              item.icon,
              width: 44,
              height: 44,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: AppFonts.LabelH.copyWith(
                    color: AppColors.greyDarker,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: AppFonts.Label.copyWith(
                    color: AppColors.greyDarker,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              Image.asset(
                'assets/icons/cancel.png',
                width: 20,
                height: 20,
                color: AppColors.greyDarker,
              ),
              const SizedBox(height: 4),
              Text(
                item.time,
                style: AppFonts.Navbar.copyWith(
                  color: AppColors.greyDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PlaylistItem {
  final String icon;
  final String title;
  final String subtitle;
  final String time;

  PlaylistItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });
}