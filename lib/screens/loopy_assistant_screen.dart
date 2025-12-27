import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_button.dart';
import '../constants/custom_icon_button.dart';

class LoopyAssistantScreen extends StatelessWidget {
  const LoopyAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Chat'),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Image.asset(
              'assets/images/image 47.png',
              width: 191,
              height: 225,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.7,
                      ),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.blueLightHover,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello!',
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'How can I assist you today?',
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.7,
                      ),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.greyLightHover,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                          bottomLeft: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Select',
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _buildClickableOptionItem('Explain xyz'),
                          _buildClickableOptionItem(
                            'What is the rate of xyz over abc',
                          ),
                          _buildClickableOptionItem('Facts about abc'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.7,
                      ),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.blueLight,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                      ),
                      child: Text(
                        'ok so...',
                        style: AppFonts.B1.copyWith(
                          color: AppColors.greyDarker,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border(
                top: BorderSide(color: Colors.transparent, width: 1),
              ),
            ),
            child: Row(
              children: [
                CustomIconButton(
                  onPressed: () {
                    // Handle left icon button press
                  },
                  style: ButtonStyle(
                    backgroundColor: AppColors.blueLight,
                    hoverBackgroundColor: AppColors.blueLight,
                    disabledBackgroundColor: AppColors.blueLight,
                    borderColor: AppColors.blueNormalActive,
                    hoverBorderColor: AppColors.blueNormalActive,
                    disabledBorderColor: AppColors.blueNormalActive,
                    textColor: AppColors.blueDark,
                    hoverTextColor: AppColors.blueDark,
                    disabledTextColor: AppColors.blueDark,
                  ),
                  icon: Image.asset(
                    'assets/icons/plus-sign.png',
                    width: 16,
                    height: 16,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.greyLightHover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'ask anything',
                        hintStyle: AppFonts.B1.copyWith(
                          color: AppColors.greyDarker,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 0,
                        ),
                        isDense: true, // Reduces the overall height of the TextField
                      ),
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                CustomIconButton(
                  onPressed: () {
                    // Handle right icon button press
                  },
                  style: ButtonStyle(
                    backgroundColor: AppColors.blueNormal,
                    hoverBackgroundColor: AppColors.blueNormal,
                    disabledBackgroundColor: AppColors.blueNormal,
                    borderColor: AppColors.blueNormalActive,
                    hoverBorderColor: AppColors.blueNormalActive,
                    disabledBorderColor: AppColors.blueNormalActive,
                    textColor: AppColors.greyDarker,
                    hoverTextColor: AppColors.greyDarker,
                    disabledTextColor: AppColors.greyDark,
                  ),
                  icon: Image.asset(
                    'assets/icons/call.png',
                    width: 18,
                    height: 18,
                    color: AppColors.greyDarker,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClickableOptionItem(String text) {
    return GestureDetector(
      onTap: () {
        print('Clicked: $text');
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.blueLightActive,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: AppColors.blueNormal,
              width: 1
          ),
        ),
        child: Text(
          text,
          style: AppFonts.B1.copyWith(color: AppColors.blueDarker),
        ),
      ),
    );
  }
}