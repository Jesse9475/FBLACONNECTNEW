import 'package:flutter/material.dart';
import '../theme/colors.dart';

enum FBLAButtonVariant { primary, secondary, outline, danger }

class FBLAButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final FBLAButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final double height;

  const FBLAButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = FBLAButtonVariant.primary,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.height = 48,
  });

  Color get _bg {
    switch (variant) {
      case FBLAButtonVariant.primary:
        return FBLAColors.primary;
      case FBLAButtonVariant.secondary:
        return FBLAColors.accent;
      case FBLAButtonVariant.outline:
      case FBLAButtonVariant.danger:
        return Colors.transparent;
    }
  }

  Color get _textColor {
    switch (variant) {
      case FBLAButtonVariant.primary:
        return Colors.white;
      case FBLAButtonVariant.secondary:
        return FBLAColors.primary;
      case FBLAButtonVariant.outline:
        return FBLAColors.primary;
      case FBLAButtonVariant.danger:
        return FBLAColors.error;
    }
  }

  Color get _borderColor {
    switch (variant) {
      case FBLAButtonVariant.outline:
        return FBLAColors.primary;
      case FBLAButtonVariant.danger:
        return FBLAColors.error;
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null || isLoading;

    Widget content;
    if (isLoading) {
      content = SizedBox(
        height: 18,
        width: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: _textColor,
        ),
      );
    } else if (icon != null) {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: _textColor),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: _textColor, fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      );
    } else {
      content = Text(text, style: TextStyle(color: _textColor, fontSize: 14, fontWeight: FontWeight.bold));
    }

    Widget button = GestureDetector(
      onTap: disabled ? null : onPressed,
      child: Opacity(
        opacity: disabled ? 0.5 : 1.0,
        child: Container(
          height: height,
          width: isFullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: _bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _borderColor, width: 1),
          ),
          alignment: Alignment.center,
          child: content,
        ),
      ),
    );

    return button;
  }
}
