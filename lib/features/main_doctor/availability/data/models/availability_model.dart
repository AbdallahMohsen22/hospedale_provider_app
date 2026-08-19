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

  factory ScheduledBreak.fromJson(Map<String, dynamic> json) {
    final start = _asString(json['start_time']);
    final end = _asString(json['end_time']);
    return ScheduledBreak(
      title: _asString(json['reason'] ?? json['title'] ?? json['name']),
      subtitle: start.isNotEmpty && end.isNotEmpty
          ? '$start - $end'
          : _asString(json['subtitle'] ?? json['schedule']),
    );
  }
  final String title;
  final String subtitle;
}

class TimeOffPeriod {
  const TimeOffPeriod({
    required this.label,
    required this.dateRange,
    required this.status,
  });

  factory TimeOffPeriod.fromJson(Map<String, dynamic> json) {
    final start = _asString(json['start_date']);
    final end = _asString(json['end_date']);
    return TimeOffPeriod(
      label: _asString(json['reason'] ?? json['label']),
      dateRange: start.isNotEmpty && end.isNotEmpty
          ? '$start - $end'
          : _asString(json['date_range']),
      status: _asString(json['status']),
    );
  }
  final String label;
  final String dateRange;
  final String status;
}

class CoverageZone {
  const CoverageZone({
    required this.city,
    required this.radiusKm,
    required this.isActive,
  });

  factory CoverageZone.fromJson(Map<String, dynamic> json) => CoverageZone(
    city: _asString(json['city']),
    radiusKm: (json['radius_km'] as num?)?.toInt() ?? 0,
    isActive: (json['is_active'] as bool?) ?? false,
  );
  final String city;
  final int radiusKm;
  final bool isActive;
}

/// Pulls a list out of an API payload regardless of whether it's the bare
/// list, `{data: [...]}`, or `{data: {<key>: [...]}}` - the doctor
/// endpoints aren't consistent about nesting depth between resources.
List<Map<String, dynamic>>? _extractList(dynamic root, String key) {
  dynamic node = root;
  if (node is Map<String, dynamic> && node['data'] != null) {
    node = node['data'];
  }
  if (node is Map<String, dynamic> && node[key] is List) {
    node = node[key];
  }
  if (node is List) {
    return node.whereType<Map<String, dynamic>>().toList();
  }
  return null;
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
    required this.availabilityStatus,
    required this.onCall,
    required this.days,
    required this.breaks,
    required this.timeOff,
    required this.substitute,
    required this.coverageEnabled,
    required this.coverageZones,
    required this.lastSyncedLabel,
  });

  factory AvailabilityData.fromJson({
    required Map<String, dynamic> availabilityJson,
    required Map<String, dynamic> breaksJson,
    required Map<String, dynamic> timeOffJson,
    required Map<String, dynamic> coverageJson,
  }) {
    final availData =
        (availabilityJson['data'] as Map<String, dynamic>?) ?? availabilityJson;
    final breaksList = _extractList(breaksJson, 'breaks');
    final timeOffList = _extractList(timeOffJson, 'time_off_requests');
    final coverageZonesList = _extractList(coverageJson, 'coverage_zones');
    final coverageData =
        (coverageJson['data'] as Map<String, dynamic>?) ?? coverageJson;
    return AvailabilityData(
      // The backend doesn't expose a boolean "on call" flag or per-day
      // working hours on GET doctor/availability - it only returns the
      // same three-way availability_status used on the Home screen.
      availabilityStatus: _asString(availData['availability_status']),
      onCall: (availData['on_call'] as bool?) ?? false,
      days:
          _extractList(availData, 'days')?.map(DaySchedule.fromJson).toList() ??
          const [],
      breaks: breaksList?.map(ScheduledBreak.fromJson).toList() ?? const [],
      timeOff: (timeOffList != null && timeOffList.isNotEmpty)
          ? TimeOffPeriod.fromJson(timeOffList.first)
          : null,
      // The backend models coverage as a list of geographic zones, not a
      // single assigned substitute doctor - there's no substitute/enabled
      // field to read, so those stay at safe defaults.
      substitute: coverageData['substitute'] != null
          ? SubstituteProvider.fromJson(
              coverageData['substitute'] as Map<String, dynamic>,
            )
          : const SubstituteProvider(name: '', specialty: ''),
      coverageEnabled: (coverageData['enabled'] as bool?) ?? false,
      coverageZones:
          coverageZonesList?.map(CoverageZone.fromJson).toList() ?? const [],
      lastSyncedLabel: _asString(coverageData['last_synced_label']),
    );
  }
  String availabilityStatus;
  bool onCall;
  final List<DaySchedule> days;
  final List<ScheduledBreak> breaks;
  final TimeOffPeriod? timeOff;
  final SubstituteProvider substitute;
  bool coverageEnabled;
  final List<CoverageZone> coverageZones;
  final String lastSyncedLabel;

  Map<String, dynamic> toJson() => {
    // The backend rejects the update with a 422 ("The availability status
    // field is required.") if this is omitted - it's read back from the
    // same GET response but was never round-tripped on save.
    'availability_status': availabilityStatus.isNotEmpty
        ? availabilityStatus
        : 'available',
    'on_call': onCall,
    'days': days.map((d) => d.toJson()).toList(),
  };
}
