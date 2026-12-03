import 'package:flutter/material.dart';
import '../../controllers/navigation_controller.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/status_badge.dart';
import 'widgets/case_summary_card.dart';

class MyCasesScreen extends StatelessWidget {
  const MyCasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: AppColors.primary,
      child: SafeArea(
        child: LayoutBuilder(
        builder: (context, constraints) {
          final headerHeight = (constraints.maxHeight * 0.2)
              .clamp(180.0, 200.0)
              .toDouble();
          final headerContentWidth = constraints.maxWidth > 720
              ? 720.0
              : constraints.maxWidth;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: headerHeight,
                child: Container(
                  color: AppColors.primary,
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                  child: Center(
                    child: SizedBox(
                      width: headerContentWidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.balance_rounded,
                            color: AppColors.onPrimary,
                            size: 56,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Welcome, Juan!',
                            style: textTheme.headlineLarge?.copyWith(
                              color: AppColors.onPrimary,
                              fontSize: 32,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'OCP Para\u00f1aque City',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onPrimary.withValues(alpha: 0.82),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(36),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _SummaryTile(
                                    label: 'Active Cases',
                                    value: '3',
                                    textTheme: textTheme,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _SummaryTile(
                                    label: 'Upcoming Hearings',
                                    value: '1',
                                    textTheme: textTheme,
                                    isUrgent: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Linked Cases',
                                  style: textTheme.titleLarge,
                                ),
                                Text(
                                  '3 total',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: AppColors.onSurfaceMuted,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            CaseSummaryCard(
                              docketNumber: 'NPS-26-0348',
                              caseTitle: 'Estafa (Art. 315, RPC)',
                              classification: 'Preliminary Investigation',
                              partyRole: 'Complainant',
                              approvedStatus: 'Hearing Scheduled',
                              statusVariant: BadgeVariant.urgent,
                              onTap: () => Navigator.pushNamed(
                                context,
                                NavigationController.caseDetail,
                              ),
                            ),
                            const SizedBox(height: 12),
                            CaseSummaryCard(
                              docketNumber: 'NPS-26-0219',
                              caseTitle: 'Qualified Theft (Art. 310, RPC)',
                              classification: 'Inquest',
                              partyRole: 'Respondent',
                              approvedStatus: 'Submitted for Resolution',
                              statusVariant: BadgeVariant.warning,
                              onTap: () => Navigator.pushNamed(
                                context,
                                NavigationController.caseDetail,
                              ),
                            ),
                            const SizedBox(height: 12),
                            CaseSummaryCard(
                              docketNumber: 'NPS-25-1842',
                              caseTitle: 'Slight Physical Injuries',
                              classification: 'Mediation',
                              partyRole: 'Complainant',
                              approvedStatus: 'For Mailing / Released',
                              statusVariant: BadgeVariant.success,
                              onTap: () => Navigator.pushNamed(
                                context,
                                NavigationController.caseDetail,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String label;
  final String value;
  final TextTheme textTheme;
  final bool isUrgent;

  const _SummaryTile({
    required this.label,
    required this.value,
    required this.textTheme,
    this.isUrgent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (isUrgent) ...[
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.onUrgentContainer,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.onSurfaceMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: textTheme.headlineLarge?.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
