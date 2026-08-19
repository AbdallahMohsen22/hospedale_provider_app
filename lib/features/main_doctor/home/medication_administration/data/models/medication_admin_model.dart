import 'package:hospedale_provider_app/core/utils/json_extract.dart';

class MedicationHistoryEntry {
  const MedicationHistoryEntry({
    required this.name,
    required this.doseAndTime,
    this.loggedBy,
  });

  factory MedicationHistoryEntry.fromJson(Map<String, dynamic> json) {
    // The real endpoint returns the visit's prescribed medication list
    // (name/dosage/duration), not an administration log - there's no
    // administered-at timestamp or logged-by field to read here. Fall back
    // to the older admin-log field names too, in case a future backend
    // revision starts returning that shape instead.
    final dosage = (json['dosage'] ?? '').toString();
    final duration = (json['duration'] ?? '').toString();
    final doseAndDuration = [
      dosage,
      duration,
    ].where((s) => s.isNotEmpty).join(' • ');
    return MedicationHistoryEntry(
      name: (json['name'] ?? json['medication_name'] ?? '').toString(),
      doseAndTime: doseAndDuration.isNotEmpty
          ? doseAndDuration
          : (json['dose_and_time'] ?? json['administered_at'] ?? '').toString(),
      loggedBy: json['logged_by'] as String?,
    );
  }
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
        (medicationsJson['data'] as Map<String, dynamic>?) ?? medicationsJson;
    // `data` is `{visit_id, medications: [...]}` on the real endpoint, not
    // a bare list - reach one level deeper, and only fall back to treating
    // `data` itself as the list if it turns out to actually be one.
    final history = extractJsonList(
      data,
      keys: const ['history', 'medications'],
    );
    final recentHistory =
        history?.map(MedicationHistoryEntry.fromJson).toList() ?? const [];
    final explicitOptions = extractRawJsonList(
      data,
      keys: const ['medication_options'],
    )?.map((e) => e.toString()).toList();
    // There's no dedicated medication-picklist endpoint yet - fall back to
    // the names of medications actually prescribed for this visit, which is
    // both a real data source and the more useful default anyway.
    final medicationOptions =
        (explicitOptions != null && explicitOptions.isNotEmpty)
        ? explicitOptions
        : recentHistory
              .map((e) => e.name)
              .where((n) => n.isNotEmpty)
              .toSet()
              .toList();
    return MedicationAdminContext(
      patientName: patientName,
      allergyLabel: (data['allergy_label'] ?? '').toString(),
      isFallRisk: (data['is_fall_risk'] as bool?) ?? false,
      heartRate: (data['heart_rate'] as num?)?.toInt() ?? 0,
      bloodPressure: (data['blood_pressure'] ?? '--').toString(),
      oxygenSat: (data['oxygen_sat'] as num?)?.toInt() ?? 0,
      recentHistory: recentHistory,
      medicationOptions: medicationOptions,
      routeOptions:
          extractRawJsonList(
            data,
            keys: const ['route_options'],
          )?.map((e) => e.toString()).toList() ??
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
