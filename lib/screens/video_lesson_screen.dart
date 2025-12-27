import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class VideoLessonScreen extends StatefulWidget {
  const VideoLessonScreen({super.key});

  @override
  State<VideoLessonScreen> createState() => _VideoLessonScreenState();
}

class _VideoLessonScreenState extends State<VideoLessonScreen> {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;

  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.network(
      'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
    );
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: false,
      looping: false,
      aspectRatio: 16 / 9,
      placeholder: Container(
        color: AppColors.blueDarker,
        child: Center(
          child: Image.asset(
            'assets/icons/play.png',
            width: 64,
            height: 64,
            color: AppColors.blueDark,
          )
        ),
      ),
      materialProgressColors: ChewieProgressColors(
        playedColor: AppColors.blueNormal,
        handleColor: AppColors.blueNormal,
        backgroundColor: AppColors.greyLight,
        bufferedColor: AppColors.greyNormal,
      ),
    );
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  void _handlePrevious() {
    Navigator.pop(context);
  }

  void _handleNextLesson() {
    // Handle next lesson button action
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Video Lesson'),
      body: Column(
        children: [
          Container(
            color: AppColors.blueLight,
            height: 240,
            child: Chewie(
              controller: _chewieController,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Stack(
                children: [
                  // Main content column
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Video Lecture Name',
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
                      const SizedBox(height: 6),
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
                            _buildCaptionItem(
                              timestamp: '2:30',
                              caption: 'Pick a set to start practicing or create a new set to work on',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              text: 'Previous',
                              onPressed: _handlePrevious,
                              style: ButtonStyle.blueLight,
                              leadingIcon: Image.asset(
                                'assets/icons/Icons-arrow-left.png',
                                width: 24,
                                height: 24,
                                color: AppColors.blueDark,
                              ),
                              height: 40,
                            ),
                          ),
                          const SizedBox(width: 32),
                          Expanded(
                            child: CustomButton(
                              text: 'Next Lesson',
                              onPressed: _handleNextLesson,
                              style: ButtonStyle.blueDark,
                              trailingIcon: Image.asset(
                                'assets/icons/Icons-arrow-right.png',
                                width: 24,
                                height: 24,
                                color: AppColors.blueDark,
                              ),
                              height: 40,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    right: 0,
                    bottom: 50,
                    child: Image.asset(
                      'assets/images/image 70.png',
                      width: 100,
                      height: 110,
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