import 'package:intl/intl.dart';

class ServiceRequestResult {
  const ServiceRequestResult({
    required this.requestId,
    required this.serviceType,
    required this.date,
    required this.status,
  });

  factory ServiceRequestResult.fromJson(
    Map<String, dynamic> json, {
    required String fallbackServiceType,
    required String fallbackDate,
  }) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;

    // Lab/radiology submission responses don't return a dedicated
    // request_id - visit_id is the only stable identifier they carry, so
    // use that as the reference shown to the doctor.
    final requestId = (data['request_id'] ?? data['id'])?.toString();
    final visitId = data['visit_id'];

    return ServiceRequestResult(
      requestId: requestId ?? (visitId != null ? 'Visit #$visitId' : ''),
      serviceType: (data['service_type'] ?? fallbackServiceType).toString(),
      date: _formatDate(
        (data['date'] ?? data['created_at'])?.toString(),
        fallbackDate,
      ),
      status: (data['status'] ?? 'Processing').toString(),
    );
  }

  static String _formatDate(String? raw, String fallback) {
    if (raw == null || raw.isEmpty) return fallback;
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
    return DateFormat('MMM d, yyyy • h:mm a').format(parsed.toLocal());
  }

  final String requestId;
  final String serviceType;
  final String date;
  final String status;
}
