import 'package:flutter/material.dart';
import '../../controllers/navigation_controller.dart';
import '../../models/notification_item.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/status_badge.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      docketNumber: 'NPS-26-0348',
      date: '28 Nov 2026',
      title: 'Hearing Notice Issued',
      description:
          'Preliminary Investigation hearing scheduled for 05 Dec 2026 at 9:30 AM, Room 304.',
      isRead: false,
    ),
    NotificationItem(
      id: '2',
      docketNumber: 'NPS-25-1842',
      date: '26 Nov 2026',
      title: 'Resolution Released for Mailing',
      description:
          'Approved resolution is now marked For Mailing / Released via registered mail.',
      isRead: false,
    ),
    NotificationItem(
      id: '3',
      docketNumber: 'NPS-26-0219',
      date: '21 Nov 2026',
      title: 'Case Submitted for Resolution',
      description:
          'Your inquest case has been submitted to the Investigating Prosecutor for resolution.',
      isRead: true,
    ),
    NotificationItem(
      id: '4',
      docketNumber: 'NPS-26-0348',
      date: '18 Nov 2026',
      title: 'Assigned to Investigating Prosecutor',
      description:
          'Case assigned to ACP Maria Lourdes Santos at OCP Parañaque City.',
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  void _handleTapNotification(NotificationItem item) {
    if (!item.isRead) {
      setState(() {
        item.isRead = true;
      });
    }
    Navigator.pushNamed(
      context,
      NavigationController.caseDetail,
      arguments: item.docketNumber,
    );
  }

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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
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
                          'Notifications',
                          style: textTheme.headlineLarge,
                        ),
                      ],
                    ),
                    if (_unreadCount > 0)
                      StatusBadge(
                        label: '$_unreadCount Unread',
                        variant: BadgeVariant.urgent,
                      )
                    else
                      const StatusBadge(
                        label: 'All Read',
                        variant: BadgeVariant.neutral,
                      ),
                  ],
                ),
                const SizedBox(height: 20),

                // Mobile Alert Feed Card
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.outline),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: List.generate(_notifications.length, (index) {
                      final item = _notifications[index];
                      final isLast = index == _notifications.length - 1;

                      return Column(
                        children: [
                          _NotificationTile(
                            item: item,
                            onTap: () => _handleTapNotification(item),
                          ),
                          if (!isLast)
                            const Divider(
                              height: 1,
                              thickness: 1,
                              color: AppColors.outline,
                            ),
                        ],
                      );
                    }),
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

class _NotificationTile extends StatelessWidget {
  final NotificationItem item;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isUnread = !item.isRead;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: AppColors.surfaceContainer,
        splashColor: AppColors.surfaceContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Unread / Read Status Dot
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isUnread
                      ? AppColors.onUrgentContainer
                      : AppColors.outline,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),

              // Docket Metadata, Title & Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.docketNumber,
                          style: AppTheme.monoSmall.copyWith(
                            color: isUnread
                                ? AppColors.primary
                                : AppColors.onSurfaceMuted,
                          ),
                        ),
                        Text(
                          item.date,
                          style: AppTheme.monoSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: isUnread
                            ? AppColors.onSurface
                            : AppColors.onSurfaceMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      style: textTheme.bodySmall,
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