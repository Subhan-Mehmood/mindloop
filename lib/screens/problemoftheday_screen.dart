import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class ProblemOfTheDayScreen extends StatefulWidget {
  const ProblemOfTheDayScreen({super.key});

  @override
  State<ProblemOfTheDayScreen> createState() => _ProblemOfTheDayScreenState();
}

class _ProblemOfTheDayScreenState extends State<ProblemOfTheDayScreen> {
  final TextEditingController _responseController = TextEditingController();

  final List<Solver> _topSolvers = [
    Solver(name: 'Player 1', time: '31 sec'),
    Solver(name: 'Player 2', time: '51 sec'),
    Solver(name: 'Player 3', time: '66 sec'),
  ];

  void _handleSubmit() {
    // Handle submit action
    final response = _responseController.text.trim();
    if (response.isNotEmpty) {
      print('Submitted response: $response');
      // Process the submission
    }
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
      appBar: const CustomAppBar(title: 'Problem of the day'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  Text(
                    'Problem Subject:',
                    style: AppFonts.H3.copyWith(
                      color: AppColors.blueNormalActive,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.blueLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quantum Physics',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.greyDarker,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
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
                      SizedBox(
                        width: 120,
                        child: CustomButton(
                          text: 'Submit',
                          trailingIcon: Image.asset(
                            'assets/icons/Icons-arrow-right.png',
                            width: 24,
                            height: 24,
                            color: AppColors.greyDarker,
                          ),
                          onPressed: _handleSubmit,
                          style: ButtonStyle.blueDark,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.greenLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Today's top solvers",
                          style: AppFonts.Sub1.copyWith(
                            color: AppColors.greenDarkActive,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          children: _topSolvers.map((solver) {
                            return Container(
                              height: 48,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white
                              ),
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/images/image_109.png',
                                    width: 24,
                                    height: 24,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      solver.name,
                                      style: AppFonts.B1.copyWith(
                                        color: AppColors.greyDarker,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    solver.time,
                                    style: AppFonts.LabelH.copyWith(
                                      color: AppColors.greenDarkActive,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Bottom tip banner
          BottomTipBanner(
            tipText: "Loopy's Tip: Pick a project that excites you! Learning is more fun when we're engaged.",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}

class Solver {
  final String name;
  final String time;

  const Solver({
    required this.name,
    required this.time,
  });
}