import 'package:flutter/material.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_theme.dart';

enum MilestoneState { completed, currentUrgent, pending }

class MilestoneStepData {
  final String title;
  final String subtitle;
  final MilestoneState state;

  const MilestoneStepData({
    required this.title,
    required this.subtitle,
    required this.state,
  });
}

class MilestoneTimeline extends StatelessWidget {
  final List<MilestoneStepData> steps;

  const MilestoneTimeline({
    super.key,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Column(
        children: List.generate(steps.length, (index) {
          final step = steps[index];
          final isLast = index == steps.length - 1;

          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Indicator Dot & Vertical Connector Line
                SizedBox(
                  width: 20,
                  child: Column(
                    children: [
                      _StepIndicator(state: step.state),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 1.5,
                            color: step.state == MilestoneState.completed
                                ? AppColors.primary
                                : AppColors.outline,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Milestone Label & Timestamp
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step.title,
                          style: _titleStyle(context, step.state),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          step.subtitle,
                          style: _subtitleStyle(context, step.state),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  TextStyle? _titleStyle(BuildContext context, MilestoneState state) {
    final base = Theme.of(context).textTheme.titleMedium;
    return switch (state) {
      MilestoneState.completed => base?.copyWith(color: AppColors.onSurface),
      MilestoneState.currentUrgent =>
        base?.copyWith(color: AppColors.onUrgentContainer),
      MilestoneState.pending =>
        base?.copyWith(color: AppColors.onSurfaceMuted),
    };
  }

  TextStyle? _subtitleStyle(BuildContext context, MilestoneState state) {
    if (state == MilestoneState.pending) {
      return Theme.of(context).textTheme.bodySmall;
    }
    return AppTheme.monoSmall;
  }
}

class _StepIndicator extends StatelessWidget {
  final MilestoneState state;

  const _StepIndicator({required this.state});

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      MilestoneState.completed => Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_rounded,
            size: 12,
            color: AppColors.onPrimary,
          ),
        ),
      MilestoneState.currentUrgent => Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.urgentContainer,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.onUrgentContainer, width: 1.5),
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.onUrgentContainer,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      MilestoneState.pending => Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.outline, width: 1.5),
          ),
        ),
    };
  }
}