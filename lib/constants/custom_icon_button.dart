import 'package:flutter/material.dart' hide ButtonStyle;

import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_button.dart';

class CustomIconButton extends StatefulWidget {
  final VoidCallback onPressed;
  final ButtonStyle style;
  final bool isLoading;
  final Widget icon;
  final double? width;
  final double? height;
  final String? tooltip;

  const CustomIconButton({
    super.key,
    required this.onPressed,
    required this.style,
    required this.icon,
    this.isLoading = false,
    this.width,
    this.height,
    this.tooltip,
  });

  @override
  State<CustomIconButton> createState() => _CustomIconButtonState();
}

class _CustomIconButtonState extends State<CustomIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.isLoading ? null : widget.onPressed,
        child: Tooltip(
          message: widget.tooltip ?? '',
          child: Container(
            width: widget.width ?? 40, // Default width for icon button
            height: widget.height ?? 40, // Default height for icon button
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
                    _getIconColor(),
                  ),
                ),
              )
                  : _buildIcon(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return IconTheme(
      data: IconThemeData(
        color: _getIconColor(),
        size: 24,
      ),
      child: widget.icon,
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

  Color _getIconColor() {
    if (widget.isLoading) {
      return widget.style.disabledTextColor ?? AppColors.greyDark;
    }
    return _isHovered
        ? widget.style.hoverTextColor ?? widget.style.textColor
        : widget.style.textColor;
  }
}