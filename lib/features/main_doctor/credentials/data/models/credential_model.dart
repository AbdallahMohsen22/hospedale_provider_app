String _asString(dynamic v) => v?.toString() ?? '';

class CredentialDocument {
  const CredentialDocument({
    required this.id,
    required this.title,
    required this.status,
    this.expiresLabel,
  });

  factory CredentialDocument.fromJson(Map<String, dynamic> json) =>
      CredentialDocument(
        id: _asString(json['id']),
        title: _asString(json['title'] ?? json['name']),
        status: _asString(json['status']).isEmpty
            ? 'pending'
            : _asString(json['status']),
        expiresLabel: json['expires_label'] as String? ??
            (json['expiry_date'] != null
                ? 'Expires: ${json['expiry_date']}'
                : null),
      );
  final String id;
  final String title;

  /// 'verified' | 'expiring' | 'pending'
  final String status;
  final String? expiresLabel;
}

class VerificationEvent {
  const VerificationEvent({
    required this.title,
    required this.date,
    this.detail,
  });

  factory VerificationEvent.fromJson(Map<String, dynamic> json) =>
      VerificationEvent(
        title: _asString(json['title']),
        date: _asString(json['date'] ?? json['created_at']),
        detail: json['detail'] as String?,
      );
  final String title;
  final String date;
  final String? detail;
}

class CredentialsData {
  const CredentialsData({required this.documents, required this.history});

  factory CredentialsData.fromJson(
    Map<String, dynamic> credentialsJson,
    Map<String, dynamic> historyJson,
  ) {
    final docsRaw =
        (credentialsJson['data'] ?? credentialsJson['credentials']) as List?;
    final historyRaw = (historyJson['data'] ?? historyJson['history'])
        as List?;
    return CredentialsData(
      documents:
          docsRaw
              ?.map(
                (e) => CredentialDocument.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      history:
          historyRaw
              ?.map(
                (e) => VerificationEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );
  }
  final List<CredentialDocument> documents;
  final List<VerificationEvent> history;
}
