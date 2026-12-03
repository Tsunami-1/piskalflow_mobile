import 'package:flutter/material.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/status_badge.dart';

class CaseSummaryCard extends StatelessWidget {
  final String docketNumber;
  final String caseTitle;
  final String classification;
  final String partyRole;
  final String approvedStatus;
  final BadgeVariant statusVariant;
  final VoidCallback onTap;

  const CaseSummaryCard({
    super.key,
    required this.docketNumber,
    required this.caseTitle,
    required this.classification,
    required this.partyRole,
    required this.approvedStatus,
    required this.statusVariant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        hoverColor: AppColors.surfaceContainer,
        splashColor: AppColors.surfaceContainer,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Docket Number, Title & Diagonal Arrow
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          docketNumber,
                          style: AppTheme.monoMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(caseTitle, style: textTheme.titleMedium),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: AppColors.onSurfaceMuted,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Classification and party role labels
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  Text(
                    classification,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    partyRole,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.onSurfaceMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Approved Status Footer
              Container(
                padding: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.outline),
                  ),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Text('Approved Status', style: textTheme.bodySmall),
                    StatusLabel(
                      label: approvedStatus,
                      variant: statusVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
