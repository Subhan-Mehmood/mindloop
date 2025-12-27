import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class StudyJournalPromptsScreen extends StatefulWidget {
  const StudyJournalPromptsScreen({super.key});

  @override
  State<StudyJournalPromptsScreen> createState() => _StudyJournalPromptsScreenState();
}

class _StudyJournalPromptsScreenState extends State<StudyJournalPromptsScreen> {
  final TextEditingController _responseController = TextEditingController();

  void _handleSubmit() {
    // Handle submit action
    final response = _responseController.text.trim();
    if (response.isNotEmpty) {
      print('Submitted response: $response');
    }
  }
  void _handleRegenerateResponse() {
    print('Previous button tapped');
  }

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Study Journal Prompts'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Image.asset(
                      'assets/images/image 43.png',
                      width: 200,
                      height: 230,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Journal:',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12,),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'What was the most challenging concept for today?',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.greyDarker,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'explain in bullets or paragraph',
                          style: AppFonts.B1.copyWith(
                            color: AppColors.greyDarker,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.greyLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _responseController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                        hintText: 'Type a detailed response...',
                      ),
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: CustomButton(
                          width: 90,
                          text: 'Regenerate Response',
                          onPressed: _handleRegenerateResponse,
                          style: ButtonStyle.violetDark,
                          leadingIcon: Image.asset(
                            'assets/icons/sparkles.png',
                            width: 24,
                            height: 24,
                            color: AppColors.greyLight,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      SizedBox(
                        width: 80,
                        child: CustomButton(
                          text: 'Submit',
                          onPressed: _handleSubmit,
                          style: ButtonStyle.blueDark,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Bottom tip banner
          BottomTipBanner(
            tipText: "Loopy's Tip: Answering honestly will lead to a better study help in future!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}
