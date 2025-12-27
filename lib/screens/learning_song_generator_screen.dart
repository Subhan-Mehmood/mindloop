import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class LearningSongGeneratorScreen extends StatefulWidget {
  const LearningSongGeneratorScreen({super.key});

  @override
  State<LearningSongGeneratorScreen> createState() =>
      _LearningSongGeneratorScreenState();
}

class _LearningSongGeneratorScreenState
    extends State<LearningSongGeneratorScreen> {
  bool isPlaying = false;
  double currentProgress = 0.3; // 30% progress

  final List<SongVerse> verses = [
    SongVerse(
      title: 'Verse 1',
      lyrics: 'Pick a set to start practicing or create a new set to work on',
    ),
    SongVerse(
      title: 'Verse 2',
      lyrics: 'Pick a set to start practicing or create a new set to work on',
    ),
    SongVerse(
      title: 'Verse 3',
      lyrics: 'Pick a set to start practicing or create a new set to work on',
    ),
    SongVerse(
      title: 'Verse 4',
      lyrics: 'Pick a set to start practicing or create a new set to work on',
    ),
    SongVerse(
      title: 'Verse 5',
      lyrics: 'Pick a set to start practicing or create a new set to work on',
    ),
  ];

  void _togglePlayPause() {
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  void _handleShuffle() {
    // Handle shuffle action
  }

  void _handleRepeat() {
    // Handle repeat action
  }

  void _handlePrevious() {
    // Handle previous action
  }

  void _handleNext() {
    // Handle next action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Learning Song Generator'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Periodic Table Song',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: verses.map((verse) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: AppColors.blueLightActive,
                                ),
                                padding: EdgeInsets.all(2),
                                alignment: Alignment.center,
                                width: 60,
                                child: Text(
                                  verse.title,
                                  style: AppFonts.Label.copyWith(
                                    color: AppColors.greyDarker,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                verse.lyrics,
                                style: AppFonts.B1.copyWith(
                                  color: AppColors.greyDarker,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.blueLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildControlButton(
                      iconPath: 'assets/icons/shuffle.png',
                      onPressed: _handleShuffle,
                    ),
                    _buildControlButton(
                      iconPath: 'assets/icons/previous.png',
                      onPressed: _handlePrevious,
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightActive,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: _togglePlayPause,
                        icon: Image.asset(
                          isPlaying
                              ? 'assets/icons/pause.png'
                              : 'assets/icons/play.png',
                          width: 30,
                          height: 30,
                          color: AppColors.greyDarker
                        ),
                      ),
                    ),
                    _buildControlButton(
                      iconPath: 'assets/icons/next.png',
                      onPressed: _handleNext,
                    ),
                    _buildControlButton(
                      iconPath: 'assets/icons/repeat.png',
                      onPressed: _handleRepeat,
                    ),
                  ],
                ),
                SizedBox(height: 34),
                Row(
                  children: [
                    Text(
                      '1:30',
                      style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.greyLightActive,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width:
                              MediaQuery.of(context).size.width *
                                  0.6 *
                                  currentProgress,
                              decoration: BoxDecoration(
                                color: AppColors.blueNormal,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '5:00',
                      style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom tip banner
          BottomTipBanner(
            tipText:
                "Loop's Hint: Sing along to learn the elements faster than just reading!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required String iconPath,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Image.asset(
          iconPath,
          width: 20,
          height: 20,
          color: AppColors.greyDarker,
        ),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class SongVerse {
  final String title;
  final String lyrics;

  const SongVerse({required this.title, required this.lyrics});
}
