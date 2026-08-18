class MedicationHistoryEntry {
  const MedicationHistoryEntry({
    required this.name,
    required this.doseAndTime,
    this.loggedBy,
  });

  factory MedicationHistoryEntry.fromJson(Map<String, dynamic> json) =>
      MedicationHistoryEntry(
        name: (json['name'] ?? json['medication_name'] ?? '').toString(),
        doseAndTime: (json['dose_and_time'] ?? json['administered_at'] ?? '')
            .toString(),
        loggedBy: json['logged_by'] as String?,
      );
  final String name;
  final String doseAndTime;
  final String? loggedBy;
}

class MedicationAdminContext {
  const MedicationAdminContext({
    required this.patientName,
    required this.allergyLabel,
    required this.isFallRisk,
    required this.heartRate,
    required this.bloodPressure,
    required this.oxygenSat,
    required this.recentHistory,
    required this.medicationOptions,
    required this.routeOptions,
  });

  /// [patientName] comes from the real visit-details endpoint. The
  /// vitals/allergy/fall-risk snippet and the medication/route pickers are
  /// not covered by the visit-medications endpoint yet - see the backend
  /// integration report for the requested shape.
  factory MedicationAdminContext.fromJson({
    required String patientName,
    required Map<String, dynamic> medicationsJson,
  }) {
    final data =
        (medicationsJson['data'] as Map<String, dynamic>?) ??
        medicationsJson;
    final history = (data['history'] ?? data) as List?;
    return MedicationAdminContext(
      patientName: patientName,
      allergyLabel: (data['allergy_label'] ?? '').toString(),
      isFallRisk: (data['is_fall_risk'] as bool?) ?? false,
      heartRate: (data['heart_rate'] as num?)?.toInt() ?? 0,
      bloodPressure: (data['blood_pressure'] ?? '--').toString(),
      oxygenSat: (data['oxygen_sat'] as num?)?.toInt() ?? 0,
      recentHistory:
          history
              ?.map(
                (e) =>
                    MedicationHistoryEntry.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      medicationOptions:
          (data['medication_options'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      routeOptions:
          (data['route_options'] as List?)?.map((e) => e.toString()).toList() ??
          const ['Oral (PO)', 'IV', 'IM', 'Subcutaneous'],
    );
  }
  final String patientName;
  final String allergyLabel;
  final bool isFallRisk;
  final int heartRate;
  final String bloodPressure;
  final int oxygenSat;
  final List<MedicationHistoryEntry> recentHistory;
  final List<String> medicationOptions;
  final List<String> routeOptions;
}
