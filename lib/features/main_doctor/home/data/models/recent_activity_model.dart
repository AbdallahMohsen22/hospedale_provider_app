enum RecentActivityType { prescription, labResult, message, payment }

RecentActivityType _typeFromString(String? v) {
  switch (v) {
    case 'lab_result':
      return RecentActivityType.labResult;
    case 'message':
      return RecentActivityType.message;
    case 'payment':
      return RecentActivityType.payment;
    default:
      return RecentActivityType.prescription;
  }
}

class RecentActivityItem {
  const RecentActivityItem({
    required this.type,
    required this.title,
    required this.timeAgo,
  });

  factory RecentActivityItem.fromJson(Map<String, dynamic> json) =>
      RecentActivityItem(
        type: _typeFromString(json['type'] as String?),
        title: (json['title'] ?? '').toString(),
        timeAgo: (json['time_ago'] ?? json['created_at'] ?? '').toString(),
      );

  final RecentActivityType type;
  final String title;
  final String timeAgo;
}
