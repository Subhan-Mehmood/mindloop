import 'package:flutter/material.dart';
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  // New optional parameter for actions/widgets on the right side
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions, // Initialize the optional actions parameter
  });

  // Required for a custom widget to behave like a standard AppBar in terms of height
  @override
  Size get preferredSize => const Size.fromHeight(93.0);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 93,
      width: double.infinity,
      // 16px horizontal padding as per design (will need adjustment if actions are used)
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Container(
        // Margin to push content down below the device status bar (approx 38px)
        margin: const EdgeInsets.only(top: 38, left: 0), // Removed the extra left margin here
        child: Row(
          children: [
            // 1. BACK ARROW ICON
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Image(
                image: AssetImage('assets/icons/Icons-arrow-left-02.png'),
                height: 24,
                width: 24,
              ),
            ),

            // 2. SPACER (Controls the exact gap between icon and title)
            const SizedBox(width: 8),

            // 3. TITLE TEXT (Aligned left, taking available space)
            Expanded(
              child: Text(
                title,
                style: AppFonts.H3.copyWith(color: AppColors.greyDarker),
                textAlign: TextAlign.left,
                // Ensure the title doesn't wrap excessively if actions are present
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // 4. ACTIONS (Optional Widgets like the Timer)
            if (actions != null && actions!.isNotEmpty)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: actions!,
              ),
          ],
        ),
      ),
    );
  }
}