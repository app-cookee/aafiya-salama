enum NotificationGroup { today, previous }

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.statusLabel,
    required this.typeLabel,
    required this.dateLabel,
    required this.timeLabel,
    required this.isUnread,
    required this.group,
  });

  final String id;
  final String title;
  final String body;
  final String statusLabel;
  final String typeLabel;
  final String dateLabel;
  final String timeLabel;
  final bool isUnread;
  final NotificationGroup group;

  NotificationItem copyWith({bool? isUnread}) {
    return NotificationItem(
      id: id,
      title: title,
      body: body,
      statusLabel: statusLabel,
      typeLabel: typeLabel,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      isUnread: isUnread ?? this.isUnread,
      group: group,
    );
  }
}
