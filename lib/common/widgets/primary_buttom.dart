import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key, this.onPressed, required this.text,
  });
  final BorderRadius _borderRadius = const BorderRadius.all(Radius.circular(38));
  final VoidCallback? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Ink(
        height: 64,
        decoration: BoxDecoration(
          borderRadius: _borderRadius,
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.gradiente,
          ),
        ),
        child: InkWell(
          borderRadius: _borderRadius,
          splashFactory: InkRipple.splashFactory,
          onTap: onPressed,
          child: Align(
            child: Text(
              text,
              style: AppTextStyles.getstartedText.copyWith(color: AppColors.textoinicio),
            ),
          ),
        ),
      ),
    );
  }
}