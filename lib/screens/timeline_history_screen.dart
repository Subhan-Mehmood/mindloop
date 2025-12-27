import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class TimelineHistoryScreen extends StatefulWidget {
  const TimelineHistoryScreen({super.key});

  @override
  State<TimelineHistoryScreen> createState() => _TimelineHistoryScreenState();
}

class _TimelineHistoryScreenState extends State<TimelineHistoryScreen> {
  int _selectedIndex = 0;

  final List<TimelineEvent> _timelineEvents = [
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'random details here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'random details here\nrandom details here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'random info here\nrandom details here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'Story\nrandom info here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'Story\nrandom info here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'Story\nrandom info here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'Story\nrandom info here',
    ),
    TimelineEvent(
      year: '1957',
      month: 'Sep',
      title: 'War of Something',
      description: 'Story\nrandom info here',
    ),
  ];

  void _handleSort() {
    print('Sort button pressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Timeline'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Timeline 01',
                          style: AppFonts.H3.copyWith(
                            color: AppColors.blueNormalActive,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                              'Time',
                              style:
                              AppFonts.LabelH.copyWith(
                                color: AppColors.greyDarker,
                              )
                          ),
                        ),

                        SizedBox(width: 24),

                        // Details column header
                        Expanded(
                          child: Text(
                              'Details',
                              style:
                              AppFonts.LabelH.copyWith(
                                color: AppColors.greyDarker,
                              )
                          ),
                        ),
                        const SizedBox(width: 16),

                        GestureDetector(
                          onTap: _handleSort,
                          child: Container(
                              width: 24,
                              height: 24,
                              child: Image.asset('assets/icons/sort.png',
                                color: AppColors.greyDarker,
                              )
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Wrap the entire timeline in a Stack to have continuous divider
                  Stack(
                    children: [
                      // Continuous vertical divider
                      Positioned(
                        left: 80 + 11, // 80 (Time column) + 11 (half of 24 spacing - 1 for centering)
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: 2,
                          color: AppColors.greyLight,
                        ),
                      ),

                      // Timeline content
                      Column(
                        children: _timelineEvents.asMap().entries.map((entry) {
                          final index = entry.key;
                          final event = entry.value;
                          final isSelected = index == _selectedIndex;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedIndex = index;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 80,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          event.year,
                                          style: AppFonts.LabelH.copyWith(
                                            color: AppColors.greyDarker,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                            event.month,
                                            style: AppFonts.LabelH.copyWith(
                                              color: AppColors.greyDark,
                                            )
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 24),

                                  // Details section
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? AppColors.blueLightActive
                                            : AppColors.greyLight,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                    event.title,
                                                    style: AppFonts.Sub1.copyWith(
                                                      color: AppColors.blueDarker,
                                                    )
                                                ),
                                              ),
                                              SizedBox(
                                                  width: 24,
                                                  height: 24,
                                                  child: Image.asset('assets/icons/ellipsis.png',
                                                    color: isSelected
                                                        ? AppColors.blueDarker
                                                        : AppColors.greyDarker,
                                                  )
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                              event.description,
                                              style: AppFonts.Label.copyWith(
                                                color: AppColors.blueDarker,
                                              )
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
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
            tipText: "Fun Fact: History War of _____ happened five years.",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }
}

class TimelineEvent {
  final String year;
  final String month;
  final String title;
  final String description;

  TimelineEvent({
    required this.year,
    required this.month,
    required this.title,
    required this.description,
  });
}