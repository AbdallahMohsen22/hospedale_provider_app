import 'package:hospedale_provider_app/core/utils/json_extract.dart';

class VisitPhoto {
  const VisitPhoto({required this.id, required this.url, this.caption});

  factory VisitPhoto.fromJson(Map<String, dynamic> json) => VisitPhoto(
    id: (json['id'] as num?)?.toInt() ?? 0,
    url: (json['url'] ?? json['photo_url'] ?? json['image_url'] ?? '')
        .toString(),
    caption: json['caption'] as String?,
  );
  final int id;
  final String url;
  final String? caption;
}

class UploadedReport {
  const UploadedReport({
    required this.fileName,
    required this.uploadedLabel,
    required this.sizeLabel,
  });

  factory UploadedReport.fromJson(Map<String, dynamic> json) => UploadedReport(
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
    this.photos = const [],
  });

  factory PatientDocumentationContext.fromJson({
    required String patientName,
    required Map<String, dynamic> documentationJson,
    List<VisitPhoto> photos = const [],
  }) {
    final data =
        (documentationJson['data'] as Map<String, dynamic>?) ??
        documentationJson;
    return PatientDocumentationContext(
      patientName: patientName,
      dob: (data['dob'] ?? '').toString(),
      lastUpdatedLabel: (data['last_updated_label'] ?? '').toString(),
      reports:
          extractJsonList(
            data,
            keys: const ['reports'],
          )?.map(UploadedReport.fromJson).toList() ??
          const [],
      photos: photos,
    );
  }

  PatientDocumentationContext copyWithPhotos(List<VisitPhoto> photos) =>
      PatientDocumentationContext(
        patientName: patientName,
        dob: dob,
        lastUpdatedLabel: lastUpdatedLabel,
        reports: reports,
        photos: photos,
      );
  final String patientName;
  final String dob;
  final String lastUpdatedLabel;
  final List<UploadedReport> reports;
  final List<VisitPhoto> photos;
}
