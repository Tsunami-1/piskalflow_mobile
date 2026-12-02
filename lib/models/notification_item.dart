class NotificationItem {
  final String id;
  final String docketNumber;
  final String date;
  final String title;
  final String description;
  bool isRead;

  NotificationItem({
    required this.id,
    required this.docketNumber,
    required this.date,
    required this.title,
    required this.description,
    this.isRead = false,
  });
}