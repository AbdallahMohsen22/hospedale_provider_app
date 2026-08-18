String _asString(dynamic v) => v?.toString() ?? '';

class DaySchedule {
  DaySchedule({
    required this.day,
    required this.enabled,
    required this.start,
    required this.end,
  });

  factory DaySchedule.fromJson(Map<String, dynamic> json) => DaySchedule(
    day: _asString(json['day']),
    enabled: (json['enabled'] as bool?) ?? false,
    start: _asString(json['start']).isEmpty ? '--' : _asString(json['start']),
    end: _asString(json['end']).isEmpty ? '--' : _asString(json['end']),
  );
  final String day;
  bool enabled;
  String start;
  String end;

  Map<String, dynamic> toJson() => {
    'day': day,
    'enabled': enabled,
    'start': start,
    'end': end,
  };
}

class ScheduledBreak {
  const ScheduledBreak({
    required this.title,
    required this.subtitle,
  });

  factory ScheduledBreak.fromJson(Map<String, dynamic> json) =>
      ScheduledBreak(
        title: _asString(json['title'] ?? json['name']),
        subtitle: _asString(json['subtitle'] ?? json['schedule']),
      );
  final String title;
  final String subtitle;
}

class TimeOffPeriod {
  const TimeOffPeriod({
    required this.label,
    required this.dateRange,
    required this.status,
  });

  factory TimeOffPeriod.fromJson(Map<String, dynamic> json) =>
      TimeOffPeriod(
        label: _asString(json['label'] ?? json['reason']),
        dateRange: _asString(json['date_range']),
        status: _asString(json['status']),
      );
  final String label;
  final String dateRange;
  final String status;
}

class SubstituteProvider {
  const SubstituteProvider({
    required this.name,
    required this.specialty,
  });

  factory SubstituteProvider.fromJson(Map<String, dynamic> json) =>
      SubstituteProvider(
        name: _asString(json['name']),
        specialty: _asString(json['specialty']),
      );
  final String name;
  final String specialty;
}

class AvailabilityData {
  AvailabilityData({
    required this.onCall,
    required this.days,
    required this.breaks,
    required this.timeOff,
    required this.substitute,
    required this.coverageEnabled,
    required this.lastSyncedLabel,
  });

  factory AvailabilityData.fromJson({
    required Map<String, dynamic> availabilityJson,
    required Map<String, dynamic> breaksJson,
    required Map<String, dynamic> timeOffJson,
    required Map<String, dynamic> coverageJson,
  }) {
    final availData =
        (availabilityJson['data'] as Map<String, dynamic>?) ??
        availabilityJson;
    final breaksList = (breaksJson['data'] ?? breaksJson['breaks']) as List?;
    final timeOffList =
        (timeOffJson['data'] ?? timeOffJson['time_off']) as List?;
    final coverageData =
        (coverageJson['data'] as Map<String, dynamic>?) ?? coverageJson;
    return AvailabilityData(
      onCall: (availData['on_call'] as bool?) ?? false,
      days:
          (availData['days'] as List?)
              ?.map((e) => DaySchedule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      breaks:
          breaksList
              ?.map((e) => ScheduledBreak.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      timeOff: (timeOffList != null && timeOffList.isNotEmpty)
          ? TimeOffPeriod.fromJson(timeOffList.first as Map<String, dynamic>)
          : null,
      substitute: coverageData['substitute'] != null
          ? SubstituteProvider.fromJson(
              coverageData['substitute'] as Map<String, dynamic>,
            )
          : const SubstituteProvider(name: '', specialty: ''),
      coverageEnabled: (coverageData['enabled'] as bool?) ?? false,
      lastSyncedLabel: _asString(coverageData['last_synced_label']),
    );
  }
  bool onCall;
  final List<DaySchedule> days;
  final List<ScheduledBreak> breaks;
  final TimeOffPeriod? timeOff;
  final SubstituteProvider substitute;
  bool coverageEnabled;
  final String lastSyncedLabel;

  Map<String, dynamic> toJson() => {
    'on_call': onCall,
    'days': days.map((d) => d.toJson()).toList(),
  };
}
