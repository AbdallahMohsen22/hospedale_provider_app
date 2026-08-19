enum HealthFeedType { lab, medication, imaging, followUp, hospitalization }

HealthFeedType _typeFromString(String? v) {
  switch (v) {
    case 'medication':
      return HealthFeedType.medication;
    case 'imaging':
      return HealthFeedType.imaging;
    case 'follow_up':
      return HealthFeedType.followUp;
    case 'hospitalization':
      return HealthFeedType.hospitalization;
    default:
      return HealthFeedType.lab;
  }
}

class HealthFeedEvent {
  const HealthFeedEvent({
    required this.type,
    required this.title,
    required this.date,
    required this.monthGroup,
    this.subtitle,
    this.detailLines = const [],
    this.isCritical = false,
  });

  factory HealthFeedEvent.fromJson(Map<String, dynamic> json) =>
      HealthFeedEvent(
        type: _typeFromString(json['type'] as String?),
        title: (json['title'] ?? '').toString(),
        date: (json['date'] ?? json['created_at'] ?? '').toString(),
        monthGroup: (json['month_group'] ?? '').toString(),
        subtitle: json['subtitle'] as String?,
        detailLines:
            (json['detail_lines'] is List ? json['detail_lines'] as List : null)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
        isCritical: (json['is_critical'] as bool?) ?? false,
      );

  final HealthFeedType type;
  final String title;
  final String date;
  final String monthGroup;
  final String? subtitle;
  final List<String> detailLines;
  final bool isCritical;
}
