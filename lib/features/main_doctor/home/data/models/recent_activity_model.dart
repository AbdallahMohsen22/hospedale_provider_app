/// The backend only returns a free-text `action` string and a raw
/// timestamp - no `type`/category field - so there's no honest way to
/// pick a per-category icon/color; every row renders identically.
class RecentActivityItem {
  const RecentActivityItem({required this.action, this.time});

  factory RecentActivityItem.fromJson(Map<String, dynamic> json) =>
      RecentActivityItem(
        action: (json['action'] ?? '').toString(),
        time: DateTime.tryParse(json['time']?.toString() ?? ''),
      );

  final String action;
  final DateTime? time;
}
