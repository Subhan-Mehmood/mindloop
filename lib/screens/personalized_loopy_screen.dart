import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/custom_button.dart';

class ChooseAvatarScreen extends StatelessWidget {
  const ChooseAvatarScreen({super.key});

  void _handleDone() {
    print('Done button tapped');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Choose Avatar'),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            _buildXPProgressSection(),
            _buildBlueStrip(),
            _buildTabSection(),
            Expanded(child: _buildTabContent()),
            _buildDoneButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildXPProgressSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Text(
                'XP',
                style: AppFonts.H3.copyWith(
                  color: AppColors.yellowNormalHover,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 10,
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.greyLightActive,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: 20,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppColors.yellowNormalHover,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '5/10',
                style: AppFonts.LabelH.copyWith(
                  color: AppColors.blueDarker,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(width: 40),
          Expanded(
            child: Center(
              child: Container(
                width: 240,
                height: 240,
                child: Image.asset(
                  'assets/images/mainloopychar.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlueStrip() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(color: AppColors.blueDarkActive),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Fill the XP bar to unlock the next avatar!',
              style: AppFonts.Label.copyWith(color: AppColors.yellowLightHover),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      color: Colors.white,
      child: TabBar(
        labelColor: AppColors.blueNormal,
        unselectedLabelColor: AppColors.greyNormal,
        indicatorColor: AppColors.blueNormal,
        labelStyle: AppFonts.LabelH,
        unselectedLabelStyle: AppFonts.Label,
        tabs: const [
          Tab(text: 'Skins'),
          Tab(text: 'Themes'),
          Tab(text: 'Personality'),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return const TabBarView(
      children: [
        SkinsTabContent(),
        ThemesTabContent(),
        PersonalityTabContent(),
      ],
    );
  }

  Widget _buildDoneButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: SizedBox(
        width: double.infinity,
        child: CustomButton(
          text: 'Done',
          onPressed: _handleDone,
          style: ButtonStyle(
            backgroundColor: AppColors.blueNormal,
            hoverBackgroundColor: AppColors.blueNormal,
            disabledBackgroundColor: AppColors.blueNormal,
            borderColor: AppColors.blueNormal,
            hoverBorderColor: AppColors.blueNormal,
            disabledBorderColor: AppColors.blueNormal,
            textColor: AppColors.greyDarker,
            hoverTextColor: AppColors.greyDarker,
            disabledTextColor: AppColors.greyDarker,
          ),
          height: 50,
        ),
      ),
    );
  }
}

class SkinsTabContent extends StatelessWidget {
  const SkinsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AvatarItem> skins = [
      AvatarItem(assetPath: 'assets/images/loopychar1.png', isUnlocked: true, description: 'Classic Blue'),
      AvatarItem(assetPath: 'assets/images/loopychar2.png', isUnlocked: true, description: 'Fire Red'),
      AvatarItem(assetPath: 'assets/images/loopychar3.png', isUnlocked: false, description: 'Ice Blue'),
      AvatarItem(assetPath: 'assets/images/loopychar4.png', isUnlocked: false, description: 'Nature Green'),
      AvatarItem(assetPath: 'assets/images/loopychar5.png', isUnlocked: false, description: 'Golden'),
      AvatarItem(assetPath: 'assets/images/loopychar6.png', isUnlocked: false, description: 'Dark Knight'),
      AvatarItem(assetPath: 'assets/images/loopychar7.png', isUnlocked: false, description: 'Ocean Wave'),
      AvatarItem(assetPath: 'assets/images/loopychar8.png', isUnlocked: false, description: 'Sunset'),
      AvatarItem(assetPath: 'assets/images/loopychar9.png', isUnlocked: false, description: 'Galaxy'),
      AvatarItem(assetPath: 'assets/images/loopychar10.png', isUnlocked: false, description: 'Neon Pink'),
      AvatarItem(assetPath: 'assets/images/loopychar11.png', isUnlocked: false, description: 'Forest'),
      AvatarItem(assetPath: 'assets/images/loopychar12.png', isUnlocked: false, description: 'Desert'),
      AvatarItem(assetPath: 'assets/images/loopychar13.png', isUnlocked: false, description: 'Arctic'),
      AvatarItem(assetPath: 'assets/images/loopychar14.png', isUnlocked: false, description: 'Volcano'),
      AvatarItem(assetPath: 'assets/images/loopychar15.png', isUnlocked: false, description: 'Cyber'),
    ];

    return _buildAvatarGridWithDescription(skins);
  }
}

class ThemesTabContent extends StatelessWidget {
  const ThemesTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AvatarItem> themes = [
      AvatarItem(assetPath: 'assets/images/loopychar1.png', isUnlocked: true, description: 'Light Theme'),
      AvatarItem(assetPath: 'assets/images/loopychar2.png', isUnlocked: true, description: 'Dark Theme'),
      AvatarItem(assetPath: 'assets/images/loopychar3.png', isUnlocked: false, description: 'Blue Ocean'),
      AvatarItem(assetPath: 'assets/images/loopychar4.png', isUnlocked: false, description: 'Green Nature'),
      AvatarItem(assetPath: 'assets/images/loopychar5.png', isUnlocked: false, description: 'Sunset Glow'),
      AvatarItem(assetPath: 'assets/images/loopychar6.png', isUnlocked: false, description: 'Midnight'),
      AvatarItem(assetPath: 'assets/images/loopychar7.png', isUnlocked: false, description: 'Pastel Dreams'),
      AvatarItem(assetPath: 'assets/images/loopychar8.png', isUnlocked: false, description: 'Royal Purple'),
      AvatarItem(assetPath: 'assets/images/loopychar9.png', isUnlocked: false, description: 'Cyberpunk'),
      AvatarItem(assetPath: 'assets/images/loopychar10.png', isUnlocked: false, description: 'Retro'),
      AvatarItem(assetPath: 'assets/images/loopychar11.png', isUnlocked: false, description: 'Monochrome'),
      AvatarItem(assetPath: 'assets/images/loopychar12.png', isUnlocked: false, description: 'Rainbow'),
      AvatarItem(assetPath: 'assets/images/loopychar13.png', isUnlocked: false, description: 'Space'),
      AvatarItem(assetPath: 'assets/images/loopychar14.png', isUnlocked: false, description: 'Underwater'),
      AvatarItem(assetPath: 'assets/images/loopychar15.png', isUnlocked: false, description: 'Autumn'),
    ];

    return _buildAvatarGridWithDescription(themes);
  }
}

class PersonalityTabContent extends StatelessWidget {
  const PersonalityTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AvatarItem> personalities = [
      AvatarItem(assetPath: 'assets/images/loopychar1.png', isUnlocked: true, description: 'Friendly'),
      AvatarItem(assetPath: 'assets/images/loopychar2.png', isUnlocked: true, description: 'Professional'),
      AvatarItem(assetPath: 'assets/images/loopychar3.png', isUnlocked: false, description: 'Creative'),
      AvatarItem(assetPath: 'assets/images/loopychar4.png', isUnlocked: false, description: 'Wise'),
      AvatarItem(assetPath: 'assets/images/loopychar5.png', isUnlocked: false, description: 'Funny'),
      AvatarItem(assetPath: 'assets/images/loopychar6.png', isUnlocked: false, description: 'Strict'),
      AvatarItem(assetPath: 'assets/images/loopychar7.png', isUnlocked: false, description: 'Motivational'),
      AvatarItem(assetPath: 'assets/images/loopychar8.png', isUnlocked: false, description: 'Calm'),
      AvatarItem(assetPath: 'assets/images/loopychar9.png', isUnlocked: false, description: 'Energetic'),
      AvatarItem(assetPath: 'assets/images/loopychar10.png', isUnlocked: false, description: 'Analytical'),
      AvatarItem(assetPath: 'assets/images/loopychar11.png', isUnlocked: false, description: 'Storyteller'),
      AvatarItem(assetPath: 'assets/images/loopychar12.png', isUnlocked: false, description: 'Tech Expert'),
      AvatarItem(assetPath: 'assets/images/loopychar13.png', isUnlocked: false, description: 'Philosophical'),
      AvatarItem(assetPath: 'assets/images/loopychar14.png', isUnlocked: false, description: 'Adventurous'),
      AvatarItem(assetPath: 'assets/images/loopychar15.png', isUnlocked: false, description: 'Mysterious'),
    ];

    return _buildAvatarGridWithDescription(personalities);
  }
}

Widget _buildAvatarGridWithDescription(List<AvatarItem> items) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
    child: GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.0,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(
              child: _buildAvatarItem(items[index]),
            ),
            const SizedBox(height: 8),
            Text(
              items[index].description,
              style: AppFonts.LabelH.copyWith(
                color: AppColors.greyDarker,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      },
    ),
  );
}

Widget _buildAvatarItem(AvatarItem avatar) {
  return Container(
    margin: const EdgeInsets.all(4),
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.transparent,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                avatar.assetPath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          if (!avatar.isUnlocked)
            Positioned(
              top: -4,
              right: 8,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.yellowNormalHover,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Image.asset(
                    'assets/icons/Icon-lock-password.png',
                    width: 16,
                    height: 16,
                    color: AppColors.greyDarker,
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

class AvatarItem {
  final String assetPath;
  final bool isUnlocked;
  final String description;

  AvatarItem({
    required this.assetPath,
    required this.isUnlocked,
    required this.description,
  });
}