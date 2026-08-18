class UploadedReport {
  const UploadedReport({required this.fileName, required this.uploadedLabel, required this.sizeLabel});

  factory UploadedReport.fromJson(Map<String, dynamic> json) =>
      UploadedReport(
        fileName: (json['file_name'] ?? json['name'] ?? '').toString(),
        uploadedLabel: (json['uploaded_label'] ?? json['created_at'] ?? '')
            .toString(),
        sizeLabel: (json['size_label'] ?? '').toString(),
      );
  final String fileName;
  final String uploadedLabel;
  final String sizeLabel;
}

class PatientDocumentationContext {
  const PatientDocumentationContext({
    required this.patientName,
    required this.dob,
    required this.lastUpdatedLabel,
    required this.reports,
  });

  factory PatientDocumentationContext.fromJson({
    required String patientName,
    required Map<String, dynamic> documentationJson,
  }) {
    final data =
        (documentationJson['data'] as Map<String, dynamic>?) ??
        documentationJson;
    return PatientDocumentationContext(
      patientName: patientName,
      dob: (data['dob'] ?? '').toString(),
      lastUpdatedLabel: (data['last_updated_label'] ?? '').toString(),
      reports:
          (data['reports'] as List?)
              ?.map((e) => UploadedReport.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
  final String patientName;
  final String dob;
  final String lastUpdatedLabel;
  final List<UploadedReport> reports;
}
