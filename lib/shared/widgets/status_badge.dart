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

class StatusLabel extends StatelessWidget {
  final String label;
  final BadgeVariant variant;

  const StatusLabel({
    super.key,
    required this.label,
    required this.variant,
  });

  @override
  Widget build(BuildContext context) {
    final color = switch (variant) {
      BadgeVariant.primary => AppColors.onPrimaryContainer,
      BadgeVariant.neutral => AppColors.onSurfaceMuted,
      BadgeVariant.urgent => AppColors.onUrgentContainer,
      BadgeVariant.warning => AppColors.onWarningContainer,
      BadgeVariant.success => AppColors.onSuccessContainer,
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: color,
              ),
        ),
      ],
    );
  }
}
