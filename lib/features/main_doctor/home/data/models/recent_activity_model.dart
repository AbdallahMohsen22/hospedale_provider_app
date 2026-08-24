String? _asString(dynamic v) {
  final s = v?.toString();
  return (s == null || s.isEmpty) ? null : s;
}

/// Picks the response's `_ar`/`_he` variant for the given app language,
/// falling back to `_en` and then the bare (backend-default) field.
String? _localizeText(
  String languageCode, {
  required String? ar,
  required String? he,
  required String? en,
  required String? fallback,
}) {
  if (languageCode == 'ar' && (ar?.isNotEmpty ?? false)) return ar;
  if (languageCode == 'he' && (he?.isNotEmpty ?? false)) return he;
  if (en?.isNotEmpty ?? false) return en;
  return fallback;
}

class RecentActivityItem {
  const RecentActivityItem({
    required this.action,
    this.id,
    this.type,
    this.actionEn,
    this.actionAr,
    this.actionHe,
    this.title,
    this.titleEn,
    this.titleAr,
    this.titleHe,
    this.description,
    this.descriptionEn,
    this.descriptionAr,
    this.descriptionHe,
    this.amount,
    this.status,
    this.patientName,
    this.time,
  });

  factory RecentActivityItem.fromJson(Map<String, dynamic> json) =>
      RecentActivityItem(
        id: _asString(json['id']),
        type: _asString(json['type']),
        action: (json['action'] ?? '').toString(),
        actionEn: _asString(json['action_en']),
        actionAr: _asString(json['action_ar']),
        actionHe: _asString(json['action_he']),
        title: _asString(json['title']),
        titleEn: _asString(json['title_en']),
        titleAr: _asString(json['title_ar']),
        titleHe: _asString(json['title_he']),
        description: _asString(json['description']),
        descriptionEn: _asString(json['description_en']),
        descriptionAr: _asString(json['description_ar']),
        descriptionHe: _asString(json['description_he']),
        amount: (json['amount'] as num?)?.toDouble(),
        status: _asString(json['status']),
        patientName: _asString(json['patient_name']),
        time: DateTime.tryParse(json['time']?.toString() ?? ''),
      );

  final String? id;

  /// e.g. `review`, `visit_completed`, `visit_cancelled`, `emr_condition` -
  /// drives the icon/color shown per row.
  final String? type;
  final String action;
  final String? actionEn;
  final String? actionAr;
  final String? actionHe;
  final String? title;
  final String? titleEn;
  final String? titleAr;
  final String? titleHe;
  final String? description;
  final String? descriptionEn;
  final String? descriptionAr;
  final String? descriptionHe;
  final double? amount;
  final String? status;
  final String? patientName;
  final DateTime? time;

  String localizedAction(String languageCode) =>
      _localizeText(
        languageCode,
        ar: actionAr,
        he: actionHe,
        en: actionEn,
        fallback: action,
      ) ??
      action;

  /// Falls back to the localized action sentence when the backend hasn't
  /// sent a separate `title` for this item.
  String localizedTitle(String languageCode) =>
      _localizeText(
        languageCode,
        ar: titleAr,
        he: titleHe,
        en: titleEn,
        fallback: title,
      ) ??
      localizedAction(languageCode);

  String? localizedDescription(String languageCode) => _localizeText(
    languageCode,
    ar: descriptionAr,
    he: descriptionHe,
    en: descriptionEn,
    fallback: description,
  );
}
