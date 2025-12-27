import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonStyle style;
  final bool isLoading;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.style,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
    this.width,
    this.height,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.isLoading ? null : widget.onPressed,
        child: Container(
          width: widget.width ?? 329, // Default width if not provided
          height: widget.height ?? 40, // Default height if not provided
          decoration: BoxDecoration(
            color: _getBackgroundColor(),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _getBorderColor(),
              width: 2,
            ),
          ),
          child: Center(
            child: widget.isLoading
                ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _getTextColor(),
                ),
              ),
            )
                : _buildContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final hasLeadingIcon = widget.leadingIcon != null;
    final hasTrailingIcon = widget.trailingIcon != null;

    // If no icons are provided, just return the text
    if (!hasLeadingIcon && !hasTrailingIcon) {
      return Text(
        widget.text,
        style: AppFonts.Sub1.copyWith(
          color: _getTextColor(),
        ),
      );
    }

    // Build row with icons and text
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (hasLeadingIcon) ...[
          widget.leadingIcon!,
          const SizedBox(width: 8), // Spacing between leading icon and text
        ],
        Text(
          widget.text,
          style: AppFonts.Sub1.copyWith(
            color: _getTextColor(),
          ),
        ),
        if (hasTrailingIcon) ...[
          const SizedBox(width: 8), // Spacing between text and trailing icon
          widget.trailingIcon!,
        ],
      ],
    );
  }

  Color _getBackgroundColor() {
    if (widget.isLoading) {
      return widget.style.disabledBackgroundColor ?? AppColors.greyLight;
    }
    return _isHovered
        ? widget.style.hoverBackgroundColor ?? widget.style.backgroundColor
        : widget.style.backgroundColor;
  }

  Color _getBorderColor() {
    if (widget.isLoading) {
      return widget.style.disabledBorderColor ?? AppColors.greyNormal;
    }
    return _isHovered
        ? widget.style.hoverBorderColor ?? widget.style.borderColor
        : widget.style.borderColor;
  }

  Color _getTextColor() {
    if (widget.isLoading) {
      return widget.style.disabledTextColor ?? AppColors.greyDark;
    }
    return _isHovered
        ? widget.style.hoverTextColor ?? widget.style.textColor
        : widget.style.textColor;
  }
}

class ButtonStyle {
  final Color backgroundColor;
  final Color hoverBackgroundColor;
  final Color disabledBackgroundColor;
  final Color borderColor;
  final Color hoverBorderColor;
  final Color disabledBorderColor;
  final Color textColor;
  final Color hoverTextColor;
  final Color disabledTextColor;

  const ButtonStyle({
    required this.backgroundColor,
    required this.hoverBackgroundColor,
    required this.disabledBackgroundColor,
    required this.borderColor,
    required this.hoverBorderColor,
    required this.disabledBorderColor,
    required this.textColor,
    required this.hoverTextColor,
    required this.disabledTextColor,
  });

  // Predefined styles
  static ButtonStyle get blueDark => ButtonStyle(
    backgroundColor: AppColors.blueNormal,
    hoverBackgroundColor: AppColors.blueNormal,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.blueNormalActive,
    hoverBorderColor: AppColors.blueNormalActive,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.greyDarker,
    hoverTextColor: AppColors.greyDark,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get blueLight => ButtonStyle(
    backgroundColor: AppColors.blueLight,
    hoverBackgroundColor: AppColors.blueLight,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.blueNormal,
    hoverBorderColor: AppColors.blueNormal,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.blueDark,
    hoverTextColor: AppColors.blueDarker,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get violetDark => ButtonStyle(
    backgroundColor: AppColors.violetNormal,
    hoverBackgroundColor: AppColors.violetNormal,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.violetNormalActive,
    hoverBorderColor: AppColors.violetNormalActive,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.greyLight,
    hoverTextColor: AppColors.greyDark,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get violetLight => ButtonStyle(
      backgroundColor: AppColors.violetLight,
      hoverBackgroundColor: AppColors.violetLight,
      disabledBackgroundColor: AppColors.greyLight,
      borderColor: AppColors.violetNormal,
      hoverBorderColor: AppColors.violetNormal,
      disabledBorderColor: AppColors.greyNormal,
      textColor: AppColors.violetDark,
      hoverTextColor: AppColors.violetDarker,
      disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get redDark => ButtonStyle(
    backgroundColor: AppColors.redNormal,
    hoverBackgroundColor: AppColors.redNormal,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.redNormalActive,
    hoverBorderColor: AppColors.redNormalActive,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.greyLight,
    hoverTextColor: AppColors.greyDark,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get redLight => ButtonStyle(
    backgroundColor: AppColors.redLight,
    hoverBackgroundColor: AppColors.redLight,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.redNormal,
    hoverBorderColor: AppColors.redNormal,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.redDark,
    hoverTextColor: AppColors.redDarker,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get greenDark => ButtonStyle(
    backgroundColor: AppColors.greenNormal,
    hoverBackgroundColor: AppColors.greenNormal,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.greenNormalActive,
    hoverBorderColor: AppColors.greenNormalActive,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.greyLight,
    hoverTextColor: AppColors.greyDark,
    disabledTextColor: AppColors.greyDark,
  );

  static ButtonStyle get greenLight => ButtonStyle(
    backgroundColor: AppColors.greenLight,
    hoverBackgroundColor: AppColors.greenLight,
    disabledBackgroundColor: AppColors.greyLight,
    borderColor: AppColors.greenNormal,
    hoverBorderColor: AppColors.greenNormal,
    disabledBorderColor: AppColors.greyNormal,
    textColor: AppColors.greenDark,
    hoverTextColor: AppColors.greenDarker,
    disabledTextColor: AppColors.greyDark,
  );
}