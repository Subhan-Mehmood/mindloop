import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';
import '../constants/custom_navbar.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  int _currentNavIndex = 3;
  bool _isQuestExpanded = false;
  bool _isBadgesExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildAchievementsSection(),
                  const SizedBox(height: 8),
                  _buildCollectButton(),
                  const SizedBox(height: 40),
                  _buildStatsCards(),
                  const SizedBox(height: 16),
                  _buildExpandableContainers(),
                  const SizedBox(height: 200),
                ],
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: CustomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (index) {
                setState(() {
                  _currentNavIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection() {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/treasure-xp.png',
            width: 162,
            height: 159,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '100',
                style: AppFonts.H2.copyWith(
                  color: AppColors.blueDark,
                ),
              ),
              Text(
                'Success Points',
                style: AppFonts.B1.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCollectButton() {
    return SizedBox(
      width: double.infinity,
      child: CustomButton(
        text: 'Collect',
        onPressed: () {
          // Handle collect button press
        },
        style: ButtonStyle(
          backgroundColor: AppColors.blueLight,
          hoverBackgroundColor: AppColors.blueLight,
          disabledBackgroundColor: AppColors.blueLight,
          borderColor: AppColors.blueNormal,
          hoverBorderColor: AppColors.blueNormal,
          disabledBorderColor: AppColors.blueNormal,
          textColor: AppColors.blueDark,
          hoverTextColor: AppColors.blueDark,
          disabledTextColor: AppColors.blueDark,
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            count: '12',
            title: 'Badges',
            iconPath: 'assets/images/treasure.png',
            countColor: AppColors.violetDarkActive,
            titleColor: AppColors.greyDarker,
            color: AppColors.violetLightActive,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            count: '12',
            title: 'Total XPs',
            iconPath: 'assets/images/xp.png',
            countColor: AppColors.yellowDarkActive,
            titleColor: AppColors.greyDarker,
            color: AppColors.yellowLightActive,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            count: '12',
            title: 'Streaks',
            iconPath: 'assets/images/plant.png',
            countColor: AppColors.greenDarkActive,
            titleColor: AppColors.greyDarker,
            color: AppColors.greenLightActive,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            count: '12',
            title: 'Diamond',
            iconPath: 'assets/images/diamond.png',
            countColor: AppColors.blueDarkActive,
            titleColor: AppColors.blueDarker,
            color: AppColors.blueLightActive,
          ),
        ),
      ],
    );
  }

  Widget _buildExpandableContainers() {
    return Column(
      children: [
        _buildExpandableContainer(
          title: 'Badges & Medals',
          isExpanded: _isBadgesExpanded,
          onTap: () {
            setState(() {
              _isBadgesExpanded = !_isBadgesExpanded;
            });
          },
          children: _isBadgesExpanded
              ? [
            _buildBadgeGrid(),
          ]
              : [],
        ),
        const SizedBox(height: 12),
        _buildExpandableContainer(
          title: 'Quests & Mission',
          isExpanded: _isQuestExpanded,
          onTap: () {
            setState(() {
              _isQuestExpanded = !_isQuestExpanded;
            });
          },
          children: _isQuestExpanded
              ? [
            _buildBadgeGrid(),
          ]
              : [],
        ),
        const SizedBox(height: 12),
        _buildTaskItem('Today\'s Mission: 1 Lesson', isCompleted: true),
        const SizedBox(height: 8),
        _buildTaskItem('Today\'s Task: 1 Lesson', isCompleted: true),
        const SizedBox(height: 8),
        _buildTaskItem('Today\'s Task: 1 Lesson', isCompleted: true),
      ],
    );
  }

  Widget _buildExpandableContainer({
    required String title,
    required bool isExpanded,
    required VoidCallback onTap,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: onTap,
            title: Text(
              title,
              style: AppFonts.Sub1.copyWith(
                color: AppColors.greyDarker,
              ),
            ),
            trailing: Image.asset(
              isExpanded ? 'assets/icons/arrow-up.png' : 'assets/icons/arrow-down.png',
              width: 24,
              height: 24,
              color: AppColors.greyDarker,
            ),
          ),

          if (isExpanded && children.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: children,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBadgeGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 4,
        mainAxisSpacing: 1,
        childAspectRatio: 0.8,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return _buildBadgeItem('Badge ${index + 1}');
      },
    );
  }

  Widget _buildBadgeItem(String badgeName) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          child: Center(
            child: Image.asset(
              'assets/images/treasure.png',
              width: 50,
              height: 50,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          badgeName,
          style: AppFonts.LabelH.copyWith(
            color: AppColors.greyDarker,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildTaskItem(String text, {required bool isCompleted}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greenLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              text,
              style: AppFonts.Sub1.copyWith(color: AppColors.greyDarker),
            ),
          ),
          Image.asset(
            isCompleted ? 'assets/icons/done.png' : 'assets/icons/arrow-right.png',
            width: 24,
            height: 24,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String count;
  final String title;
  final String iconPath;
  final Color color;
  final Color countColor;
  final Color titleColor;

  const _StatCard({
    required this.count,
    required this.title,
    required this.iconPath,
    required this.color,
    required this.countColor,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 76,
          height: 74,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  count,
                  style: AppFonts.H2.copyWith(color: countColor),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: AppFonts.Label.copyWith(color: titleColor),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -20,
          left: -12,
          child: Container(
            width: 42,
            height: 42,
            child: Center(
              child: Image.asset(
                iconPath,
                width: 42,
                height: 42,
              ),
            ),
          ),
        ),
      ],
    );
  }
}