import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';

class AudioLessonScreen extends StatefulWidget {
  const AudioLessonScreen({super.key});

  @override
  State<AudioLessonScreen> createState() => _AudioLessonScreenState();
}

class _AudioLessonScreenState extends State<AudioLessonScreen> {
  bool _isPlaying = false;
  bool _isShuffled = false;
  bool _isRepeated = false;
  double _currentPosition = 0.3;

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _toggleShuffle() {
    setState(() {
      _isShuffled = !_isShuffled;
    });
  }

  void _toggleRepeat() {
    setState(() {
      _isRepeated = !_isRepeated;
    });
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
      appBar: const CustomAppBar(title: 'Audio Lesson'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              // Increased height to prevent overflow
              height: 320,
              decoration: BoxDecoration(
                color: AppColors.blueLight,
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.all(20.0), // Reduced inner padding
              child: Column(
                children: [
                  // Audio image
                  Container(
                    width: 160, // Slightly smaller
                    height: 160, // Slightly smaller
                    decoration: BoxDecoration(
                      color: AppColors.yellowLightActive,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/Frame 168.png',
                        width: 100, // Adjusted size
                        height: 100, // Adjusted size
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    height: 6,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.greyLightActive,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _currentPosition,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.blueNormal,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8), // Reduced spacing

                  // Time indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '1:30',
                        style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
                      ),
                      Text(
                        '5:00',
                        style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12), // Reduced spacing

                  // Controls row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Shuffle button
                      IconButton(
                        onPressed: _toggleShuffle,
                        icon: Image.asset(
                          'assets/icons/shuffle.png',
                          width: 20, // Smaller icons
                          height: 20, // Smaller icons
                          color: _isShuffled ? AppColors.blueNormal : AppColors.greyDarker,
                        ),
                      ),

                      // Previous button
                      IconButton(
                        onPressed: _handlePrevious,
                        icon: Image.asset(
                          'assets/icons/previous.png',
                          width: 20, // Smaller icons
                          height: 20, // Smaller icons
                          color: AppColors.greyDarker,
                        ),
                      ),

                      // Play/Pause button
                      GestureDetector(
                        onTap: _togglePlayPause,
                        child: Container(
                          width: 44, // Slightly smaller
                          height: 44, // Slightly smaller
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              _isPlaying
                                  ? 'assets/icons/pause.png'
                                  : 'assets/icons/play.png',
                              width: 20, // Smaller icons
                              height: 20, // Smaller icons
                              color: AppColors.greyDarker,
                            ),
                          ),
                        ),
                      ),

                      // Next button
                      IconButton(
                        onPressed: _handleNext,
                        icon: Image.asset(
                          'assets/icons/next.png',
                          width: 20, // Smaller icons
                          height: 20, // Smaller icons
                          color: AppColors.greyDarker,
                        ),
                      ),

                      // Repeat button
                      IconButton(
                        onPressed: _toggleRepeat,
                        icon: Image.asset(
                          'assets/icons/repeat.png',
                          width: 20, // Smaller icons
                          height: 20, // Smaller icons
                          color: _isRepeated ? AppColors.blueNormal : AppColors.greyDarker,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Audio Lecture Name',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Captions',
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.greyDarker,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView(
                      children: [
                        _buildCaptionItem(
                          timestamp: '0:47',
                          caption: 'Pick a set to start practicing or create a new set to work on',
                        ),
                        _buildCaptionItem(
                          timestamp: '1:15',
                          caption: 'Pick a set to start practicing or create a new set to work on',
                        ),
                      ],
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerRight,
                    child: Image.asset(
                      'assets/images/image 70.png',
                      width: 100, // Slightly smaller
                      height: 100, // Slightly smaller
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaptionItem({
    required String timestamp,
    required String caption,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.blueLightActive,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'Timestamp $timestamp',
              style: AppFonts.Label.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  caption,
                  style: AppFonts.B1.copyWith(
                    color: AppColors.greyDarker,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}