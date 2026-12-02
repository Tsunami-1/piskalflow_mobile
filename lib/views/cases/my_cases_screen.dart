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

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Mobile Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'OCP Parañaque City',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.onSurfaceMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Welcome, Juan!',
                            style: textTheme.headlineLarge,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: AppColors.outline),
                      ),
                      child: Text(
                        '03 DEC 2026',
                        style: AppTheme.monoSmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // 2-Column Summary Strip
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.outline),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Active Cases',
                                style: textTheme.labelMedium?.copyWith(
                                  color: AppColors.onSurfaceMuted,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '3',
                                style: textTheme.headlineLarge?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.urgentContainer,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.urgentOutline),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Upcoming Hearings',
                                style: textTheme.labelMedium?.copyWith(
                                  color: AppColors.onUrgentContainer,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '1',
                                style: textTheme.headlineLarge?.copyWith(
                                  color: AppColors.onUrgentContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Linked Cases Section Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Linked Cases', style: textTheme.titleLarge),
                    Text(
                      '3 total',
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.onSurfaceMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Case Card 1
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

                // Case Card 2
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

                // Case Card 3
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
    );
  }
}