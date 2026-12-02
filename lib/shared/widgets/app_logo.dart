import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool inverted;

  const AppLogo({
    super.key,
    this.size = 44,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = inverted ? AppColors.surface : AppColors.primary;
    final fgColor = inverted ? AppColors.primary : AppColors.onPrimary;
    final borderRadius = size * 0.27;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: inverted
              ? AppColors.outline
              : AppColors.primaryContainer.withValues(alpha: 0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.12),
            blurRadius: size * 0.3,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Subtle inner institutional frame
          Container(
            width: size * 0.82,
            height: size * 0.82,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius * 0.72),
              border: Border.all(
                color: fgColor.withValues(alpha: 0.16),
                width: 1,
              ),
            ),
          ),
          // Scales of justice emblem
          Icon(
            Icons.balance_rounded,
            color: fgColor,
            size: size * 0.54,
          ),
        ],
      ),
    );
  }
}