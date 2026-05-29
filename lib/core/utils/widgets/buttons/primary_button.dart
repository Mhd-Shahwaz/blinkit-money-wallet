import 'package:flutter/material.dart';
import 'package:shahwaz/core/utils/constant/app_color.dart';

class PrimaryButton extends StatelessWidget {
  final IconData? icon;
  final Widget? child;
  final String buttonText;
  final VoidCallback? onPressed;
  final double borderRadius;
  final bool toUpperCase;
  final Color backgroundColor;

  const PrimaryButton({
    super.key,
    this.icon,
    this.child,
    this.borderRadius = 20,
    this.onPressed,
    required this.buttonText,
    this.backgroundColor = AppColors.green,
    this.toUpperCase = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      backgroundColor: backgroundColor,
      disabledBackgroundColor: backgroundColor.withValues(alpha: 0.5),
      foregroundColor: AppColors.white,
    );
    final buttonTextWidget = Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        toUpperCase ? buttonText.toUpperCase() : buttonText,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
    return ElevatedButton(
      onPressed: onPressed,
      style: buttonStyle,
      child: child ?? buttonTextWidget,
    );
  }
}
