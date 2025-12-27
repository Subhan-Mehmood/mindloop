import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_navbar.dart';

class FindFriendsScreen extends StatefulWidget {
  const FindFriendsScreen({super.key});

  @override
  State<FindFriendsScreen> createState() => _FindFriendsScreenState();
}

class _FindFriendsScreenState extends State<FindFriendsScreen> {
  int _selectedTab = 0;

  final List<FriendEntry> _myFriends = [
    FriendEntry(
      name: 'Player 1',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
    FriendEntry(
      name: 'Player 2',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
    FriendEntry(
      name: 'Player 3',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
  ];

  final List<FriendEntry> _searchResults = [
    FriendEntry(
      name: 'Player 1',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
    FriendEntry(
      name: 'Player 2',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
    FriendEntry(
      name: 'Player 3',
      avatar: 'assets/images/Loopy 7.png',
      isCurrentUser: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Find Friends'),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildMyFriendsHeader(),
                  const SizedBox(height: 16),
                  _buildMyFriendsList(),
                  const SizedBox(height: 32),
                  _buildTabButtons(),
                  const SizedBox(height: 24),
                  _buildSearchContainer(),
                  const SizedBox(height: 24),

                  _selectedTab == 0
                      ? _buildSearchResultsList()
                      : _buildFriendRequestsList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyFriendsHeader() {
    return Container(
      width: double.infinity,
      height: 58,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blueDarker,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'My Friends',
            style: AppFonts.Label.copyWith(color: AppColors.yellowLightHover),
          ),
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: AppColors.blueLightActive,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '10',
                  style: AppFonts.LabelH.copyWith(
                    color: AppColors.blueDarker,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMyFriendsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _myFriends.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final friend = _myFriends[index];
        return _buildFriendItem(
          friend: friend,
          trailingText: 'remove',
          onTrailingPressed: () {
            // Handle remove friend
            setState(() {
              _myFriends.removeAt(index);
            });
          },
        );
      },
    );
  }

  Widget _buildTabButtons() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 0;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTab == 0
                      ? AppColors.blueDarkActive
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'Search Friends',
                    style: AppFonts.Label.copyWith(
                      color: _selectedTab == 0
                          ? Colors.white
                          : AppColors.greyDarker,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 1;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTab == 1
                      ? AppColors.blueDarkActive
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'Friend Requests',
                    style: AppFonts.Label.copyWith(
                      color: _selectedTab == 1
                          ? Colors.white
                          : AppColors.greyDarker,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchContainer() {
    return Container(
      width: double.infinity,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.greyLightHover,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Search People...',
              style: AppFonts.B1.copyWith(color: AppColors.greyDarker),
            ),
          ),
          Image.asset(
            'assets/icons/search.png',
            width: 24,
            height: 24,
            color: AppColors.greyDarker,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResultsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _searchResults.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final friend = _searchResults[index];
        return _buildFriendItem(
          friend: friend,
          trailingText: 'add',
          onTrailingPressed: () {
            // Handle add friend
            _showAddFriendDialog(friend.name);
          },
        );
      },
    );
  }

  Widget _buildFriendRequestsList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _searchResults.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final friend = _searchResults[index];
        return _buildFriendItem(
          friend: friend,
          trailingText: 'accept',
          onTrailingPressed: () {
            // Handle accept friend request
            _showAcceptRequestDialog(friend.name);
          },
        );
      },
    );
  }

  Widget _buildFriendItem({
    required FriendEntry friend,
    required String trailingText,
    required VoidCallback onTrailingPressed,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: AppColors.blueDarkActive,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Image.asset(
                friend.avatar,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              friend.name,
              style: AppFonts.B1.copyWith(
                color: AppColors.greyDarkActive,
                fontWeight: friend.isCurrentUser
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
          GestureDetector(
            onTap: onTrailingPressed,
            child: Text(
              trailingText,
              style: AppFonts.Navbar.copyWith(
                color: AppColors.blueDark,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddFriendDialog(String friendName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Friend'),
        content: Text('Send friend request to $friendName?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppFonts.Label.copyWith(
                color: AppColors.blueDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle sending friend request
            },
            child: Text('Send Request',
              style: AppFonts.Label.copyWith(
                color: AppColors.blueDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAcceptRequestDialog(String friendName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Accept Request'),
        content: Text('Accept friend request from $friendName?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
              style: AppFonts.Label.copyWith(
                color: AppColors.blueDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle accepting friend request
            },
            child: Text('Accept',
              style: AppFonts.Label.copyWith(
                color: AppColors.blueDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FriendEntry {
  final String name;
  final String avatar;
  final bool isCurrentUser;

  FriendEntry({
    required this.name,
    required this.avatar,
    required this.isCurrentUser,
  });
}
