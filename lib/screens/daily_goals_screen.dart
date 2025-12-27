import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';

import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';

class DailyGoalsScreen extends StatefulWidget {
  const DailyGoalsScreen({super.key});

  @override
  State<DailyGoalsScreen> createState() => _DailyGoalsScreenState();
}

class _DailyGoalsScreenState extends State<DailyGoalsScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _goalNameController = TextEditingController();

  void _handleSetNewGoal() {
    print('Generate New button tapped');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'My Daily Goals'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5),
            _buildMonthHeader(),
            const SizedBox(height:5),

            _buildCalendarSection(),
            const SizedBox(height: 5),

            _buildScheduleToday(),
            const SizedBox(height: 5),

            Expanded(
              child: _buildGoalsList(),
            ),

            _buildSetNewGoalButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'September 2025',
          style: AppFonts.H3.copyWith(
            color: AppColors.blueNormalActive,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mo', 'Tu', 'Wed', 'Th', 'Fr', 'Sa', 'Su']
                .map((day) => Expanded(
              child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: AppFonts.Label.copyWith(
                    color: AppColors.greyDarkHover,
                    fontWeight: FontWeight.w500,
                  )
              ),
            ))
                .toList(),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [13, 14, 15, 16, 17, 19, 19]
                .asMap()
                .entries
                .map((entry) => Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: entry.key == 3 ? AppColors.blueLightActive : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  entry.value.toString(),
                  textAlign: TextAlign.center,
                  style: AppFonts.H3.copyWith(
                    color: entry.key == 3 ? AppColors.blueDark : AppColors.greyDarker,
                  ),
                ),
              ),
            ))
                .toList(),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [20, 21, 22, 23, 24, 25, 26]
                .asMap()
                .entries
                .map((entry) => Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: entry.key == 3 ? AppColors.blueLightActive : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  entry.value.toString(),
                  textAlign: TextAlign.center,
                  style: AppFonts.H3.copyWith(
                    color: entry.key == 3 ? AppColors.blueDark : AppColors.greyDarker,
                  ),
                ),
              ),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleToday() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Schedule Today',
          style: AppFonts.Sub1.copyWith(
            color:  AppColors.greyDarker,
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: ['08.00', '10.00', '12.00', '14.00', '16.00']
                  .map((time) => Container(
                height: 35,
                padding: const EdgeInsets.only(right: 12),
                child: Text(
                  time,
                  style: AppFonts.Label.copyWith(
                    color: AppColors.greyDark,
                  ),
                ),
              ))
                  .toList(),
            ),
            Expanded(
              child: Column(
                children: [
                  _buildTimelineEvent('Chemistry Review', '22 Wednesday', AppColors.violetLightActive),
                  _buildTimelineEvent('Spanish New Lesson', '26 Sunday', AppColors.violetLightActive),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimelineEvent(String title, String date, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFonts.Sub1.copyWith(
                    color:  AppColors.greyDarker,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: AppFonts.Label.copyWith(
                    color:  AppColors.greyDarker,
                  ),
                ),
              ],
            ),
          ),
          // Cross asset icon at trailing end
          Container(
            width: 24,
            height: 24,
            child: Image.asset(
              'assets/icons/cancel.png',
              width: 16,
              height: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: AppFonts.LabelH.copyWith(
            color: AppColors.greyDarker,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.greyLightHover,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 8),
                child: Image.asset(
                  'assets/icons/calendar.png',
                  width: 24,
                  height: 24,
                  color: AppColors.greyNormal,
                ),
              ),
              Text(
                '23 Thursday',
                style: AppFonts.B1.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Goal Name',
          style: AppFonts.LabelH.copyWith(
            color: AppColors.greyDarker,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.greyLightHover,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 8),
              ),
              Text(
                'Goal Name...',
                style: AppFonts.B1.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSetNewGoalButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: CustomButton(
        text: 'Set New Goal',
        onPressed: _handleSetNewGoal,
        style: ButtonStyle(
          backgroundColor: AppColors.blueNormal,
          hoverBackgroundColor: AppColors.blueNormal,
          disabledBackgroundColor: AppColors.blueNormal,
          borderColor: AppColors.blueNormalActive,
          hoverBorderColor: AppColors.blueNormalActive,
          disabledBorderColor: AppColors.blueNormalActive,
          textColor: AppColors.greyDarker,
          hoverTextColor: AppColors.greyDarker,
          disabledTextColor: AppColors.greyDarker,
        ),
        height: 50,
      ),
    );
  }
}