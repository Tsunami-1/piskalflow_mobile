import 'package:flutter/material.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/status_badge.dart';
import 'widgets/milestone_timeline.dart';

class CaseDetailScreen extends StatelessWidget {
  const CaseDetailScreen({super.key});

  static const List<MilestoneStepData> _demoMilestones = [
    MilestoneStepData(
      title: 'Case Received',
      subtitle: '14 Nov 2026 • 10:15 AM',
      state: MilestoneState.completed,
    ),
    MilestoneStepData(
      title: 'Assigned to Prosecutor',
      subtitle: '18 Nov 2026 • 2:40 PM',
      state: MilestoneState.completed,
    ),
    MilestoneStepData(
      title: 'Hearing Scheduled',
      subtitle: '28 Nov 2026 • 4:05 PM',
      state: MilestoneState.currentUrgent,
    ),
    MilestoneStepData(
      title: 'Submitted for Resolution',
      subtitle: 'Pending',
      state: MilestoneState.pending,
    ),
    MilestoneStepData(
      title: 'Approved',
      subtitle: 'Pending',
      state: MilestoneState.pending,
    ),
    MilestoneStepData(
      title: 'For Mailing / Released',
      subtitle: 'Pending',
      state: MilestoneState.pending,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Contextual Detail Header
                  Row(
                    children: [
                      SizedBox(
                        width: 44,
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.surface,
                            foregroundColor: AppColors.onSurface,
                            side: const BorderSide(color: AppColors.outline),
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            size: 20,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NPS-26-0348',
                              style: AppTheme.monoMedium.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            Text(
                              'Case Details',
                              style: textTheme.headlineMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Terracotta-Tinted Upcoming Hearing Schedule Banner
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.urgentContainer,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.urgentOutline),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.event_available_rounded,
                              size: 20,
                              color: AppColors.onUrgentContainer,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Upcoming Hearing Schedule',
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.onUrgentContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '05 Dec 2026 • 9:30 AM',
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.onUrgentContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Room 304, Hall of Justice, Parañaque City',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.onUrgentContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Permitted Case Summary Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.outline),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Permitted Case Summary',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        const StatusBadge(
                          label: 'Preliminary Investigation',
                          variant: BadgeVariant.primary,
                        ),
                        const SizedBox(height: 12),
                        const Divider(color: AppColors.outline, height: 1),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _MetadataCell(
                                label: 'Nature of Offense',
                                value: 'Estafa (Art. 315)',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _MetadataCell(
                                label: 'Your Role',
                                value: 'Complainant',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _MetadataCell(
                                label: 'Date Filed',
                                value: '14 Nov 2026',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _MetadataCell(
                                label: 'Assigned Prosecutor',
                                value: 'ACP M. L. Santos',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Vertical Mobile Stepper Timeline
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.outline),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Progress Timeline',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Only approved public milestones are displayed.',
                          style: textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        const MilestoneTimeline(steps: _demoMilestones),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetadataCell extends StatelessWidget {
  final String label;
  final String value;

  const _MetadataCell({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.onSurfaceMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: textTheme.bodyMedium),
      ],
    );
  }
}