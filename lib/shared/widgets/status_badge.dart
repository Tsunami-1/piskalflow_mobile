import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum BadgeVariant { primary, neutral, urgent, warning, success }

class StatusBadge extends StatelessWidget {
  final String label;
  final BadgeVariant variant;

  const StatusBadge({
    super.key,
    required this.label,
    this.variant = BadgeVariant.neutral,
  });

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (variant) {
      BadgeVariant.primary => (
          AppColors.primaryContainer,
          AppColors.onPrimaryContainer,
        ),
      BadgeVariant.neutral => (
          AppColors.surfaceContainer,
          AppColors.onSurface,
        ),
      BadgeVariant.urgent => (
          AppColors.urgentContainer,
          AppColors.onUrgentContainer,
        ),
      BadgeVariant.warning => (
          AppColors.warningContainer,
          AppColors.onWarningContainer,
        ),
      BadgeVariant.success => (
          AppColors.successContainer,
          AppColors.onSuccessContainer,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
            ),
      ),
    );
  }
}