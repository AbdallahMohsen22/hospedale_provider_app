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
    return ServiceRequestResult(
      requestId: (data['request_id'] ?? data['id'] ?? '').toString(),
      serviceType: (data['service_type'] ?? fallbackServiceType).toString(),
      date: (data['date'] ?? data['created_at'] ?? fallbackDate).toString(),
      status: (data['status'] ?? 'Processing').toString(),
    );
  }
  final String requestId;
  final String serviceType;
  final String date;
  final String status;
}
