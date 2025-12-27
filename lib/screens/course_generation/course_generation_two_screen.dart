import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import '../../constants/custom_progress_bar.dart';
import 'course_generation_three_screen.dart';

class CourseGenerationTwoScreen extends StatefulWidget {
  const CourseGenerationTwoScreen({super.key});

  @override
  State<CourseGenerationTwoScreen> createState() => _CourseGenerationTwoScreenState();
}

class _CourseGenerationTwoScreenState extends State<CourseGenerationTwoScreen> {
  final double _progress = 0.34;
  String _coursePrompt = '';

  void _handleUpload() {
    print('Upload material tapped - triggering file picker.');
  }

  void _handleGenerate() {
    print('Generate Course button tapped. Navigating to CourseGenerationThreeScreen');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CourseGenerationThreeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Progress Bar (Top)
          const SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: CustomProgressBar(
              progress: _progress,
              height: 8.0,
              gradientColors: const [AppColors.blueNormal, AppColors.violetNormal],
            ),
          ),

          // Main Content Scrollable Area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Loopy Image
                  Image.asset(
                    'assets/images/image 37.png',
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),

                  // Course Generation Prompt Section with Upload inside
                  Container(
                    padding: const EdgeInsets.all(12), // Increased padding
                    height: 320, // Increased container height
                    decoration: BoxDecoration(
                      color: AppColors.greyLightHover,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.greyLight.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Text field with increased height
                        Container(
                          height: 200, // Increased text field height
                          child: TextFormField(
                            initialValue: _coursePrompt,
                            onChanged: (value) {
                              setState(() {
                                _coursePrompt = value;
                              });
                            },
                            maxLines: null, // Allows unlimited lines
                            expands: true, // Takes all available space
                            textAlignVertical: TextAlignVertical.top,
                            decoration: InputDecoration(
                              hintText: 'Describe your course topic, learning objectives, target audience, or any specific requirements...',
                              hintStyle: AppFonts.B1.copyWith(color: AppColors.greyNormal),
                              filled: true,
                              fillColor: AppColors.greyLightHover,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
                          ),
                        ),
                        Spacer(),

                        // Upload Course Content inside the container
                        CustomButton(
                          text: 'Upload Course Content',
                          onPressed: _handleUpload,
                          style: ButtonStyle.blueLight,
                          leadingIcon: Icon(
                            Icons.cloud_upload_outlined,
                            color: AppColors.blueNormal,
                            size: 24,
                          ),
                          height: 40, // Increased button height
                          width: double.infinity,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Generate Courses Button (Bottom) using CustomButton
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: CustomButton(
              text: 'Generate Course',
              onPressed: _handleGenerate,
              style: ButtonStyle.violetDark,
              leadingIcon: Icon(
                Icons.flare_outlined,
                color: Colors.white,
                size: 24,
              ),
              height: 40, // Increased button height
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}