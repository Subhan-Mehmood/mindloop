import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_navbar.dart';

class LeaderBoardScreen extends StatefulWidget {
  const LeaderBoardScreen({super.key});

  @override
  State<LeaderBoardScreen> createState() => _LeaderBoardScreenState();
}

class _LeaderBoardScreenState extends State<LeaderBoardScreen> {
  int _currentNavIndex = 2;

  final List<LeaderboardEntry> _leaderboardData = [
    LeaderboardEntry(
      rank: 1,
      name: 'Player 1',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 2,
      name: 'You',
      points: '123 points',
      isCurrentUser: true,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 3,
      name: 'Player 3',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 4,
      name: 'Player 4',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 5,
      name: 'Player 5',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 6,
      name: 'Player 6',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
    LeaderboardEntry(
      rank: 7,
      name: 'Player 7',
      points: '123 points',
      isCurrentUser: false,
      avatar: 'assets/images/Loopy 7.png',
    ),
  ];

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
                  _buildTrophySection(),
                  const SizedBox(height: 30),
                  _buildLoopyCharactersSection(),
                  const SizedBox(height: 20),
                  _buildLeaderboardSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Custom Navigation Bar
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

  Widget _buildTrophySection() {
    return Center(
      child: Column(
        children: [
          Image.asset(
            'assets/images/trophy.png',
            width: 45,
            height: 42,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  Widget _buildLoopyCharactersSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/Loopy 7.png',
                  width: 66,
                  height: 66,
                ),
                const SizedBox(height: 8),
                Text(
                  'ABC',
                  style: AppFonts.H3.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Transform.translate(
                  offset: const Offset(0, -20),
                  child: Image.asset(
                    'assets/images/Loopy 5.png',
                    width: 95,
                    height: 96,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You',
                  style: AppFonts.H2.copyWith(
                    color: AppColors.blueDark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/Loopy 6.png',
                  width: 66,
                  height: 66,
                ),
                const SizedBox(height: 8),
                Text(
                  'XYZ',
                  style: AppFonts.H3.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardSection() {
    return Column(
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _leaderboardData.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final entry = _leaderboardData[index];
            return _buildLeaderboardItem(entry);
          },
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(LeaderboardEntry entry) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: entry.isCurrentUser ? AppColors.blueLightActive : AppColors
            .blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            child: Center(
              child: Text(
                '${entry.rank}',
                style: AppFonts.Sub1.copyWith(
                  color: AppColors.blueDarker,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: AppColors.blueLightActive,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Image.asset(
                entry.avatar,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.name,
              style: AppFonts.B1.copyWith(
                color: AppColors.greyDarkActive,
                fontWeight: entry.isCurrentUser ? FontWeight.bold : FontWeight
                    .normal,
              ),
            ),
          ),
          Text(
            entry.points,
            style: AppFonts.Navbar.copyWith(
              color: AppColors.blueDark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final String points;
  final bool isCurrentUser;
  final String avatar;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.points,
    required this.isCurrentUser,
    required this.avatar,
  });
}