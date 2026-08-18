import 'dart:convert';

class ClinicalFormsResponseModel {
  ClinicalFormsResponseModel({this.status, this.message, this.data});

  factory ClinicalFormsResponseModel.fromJson(Map<String, dynamic> json) {
    return ClinicalFormsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List?)
          ?.whereType<Map<String, dynamic>>()
          .map(ClinicalFormModel.fromJson)
          .toList(),
    );
  }

  final bool? status;
  final String? message;
  final List<ClinicalFormModel>? data;
}

class ClinicalFormResponseModel {
  ClinicalFormResponseModel({this.status, this.message, this.data});

  factory ClinicalFormResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return ClinicalFormResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: data is Map<String, dynamic>
          ? ClinicalFormModel.fromJson(data)
          : null,
    );
  }

  final bool? status;
  final String? message;
  final ClinicalFormModel? data;
}

class ClinicalSubmissionsResponseModel {
  ClinicalSubmissionsResponseModel({this.status, this.message, this.data});

  factory ClinicalSubmissionsResponseModel.fromJson(Map<String, dynamic> json) {
    return ClinicalSubmissionsResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List?)
          ?.whereType<Map<String, dynamic>>()
          .map(ClinicalFormSubmissionModel.fromJson)
          .toList(),
    );
  }

  final bool? status;
  final String? message;
  final List<ClinicalFormSubmissionModel>? data;
}

class ClinicalSubmissionResponseModel {
  ClinicalSubmissionResponseModel({this.status, this.message, this.data});

  factory ClinicalSubmissionResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return ClinicalSubmissionResponseModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: data is Map<String, dynamic>
          ? ClinicalFormSubmissionModel.fromJson(data)
          : null,
    );
  }

  final bool? status;
  final String? message;
  final ClinicalFormSubmissionModel? data;
}

class ClinicalFormModel {
  ClinicalFormModel({
    this.id,
    this.key,
    this.name,
    this.nameEn,
    this.nameAr,
    this.nameHe,
    this.description,
    this.icon,
    this.category,
    this.fields,
  });

  factory ClinicalFormModel.fromJson(Map<String, dynamic> json) {
    return ClinicalFormModel(
      id: _asInt(json['id']),
      key: json['key'] as String?,
      name: json['name'] as String?,
      nameEn: json['name_en'] as String?,
      nameAr: json['name_ar'] as String?,
      nameHe: json['name_he'] as String?,
      description: json['description'] as String?,
      icon: json['icon'] as String?,
      category: json['category'] as String?,
      fields: (json['fields'] as List?)
          ?.whereType<Map<String, dynamic>>()
          .map(ClinicalFormFieldModel.fromJson)
          .toList(),
    );
  }

  final int? id;
  final String? key;
  final String? name;
  final String? nameEn;
  final String? nameAr;
  final String? nameHe;
  final String? description;
  final String? icon;
  final String? category;
  final List<ClinicalFormFieldModel>? fields;

  String localizedName(String languageCode) {
    if (languageCode == 'ar' && (nameAr?.isNotEmpty ?? false)) {
      return nameAr!;
    }
    if (languageCode == 'he' && (nameHe?.isNotEmpty ?? false)) {
      return nameHe!;
    }
    return nameEn ?? name ?? key ?? '';
  }
}

class ClinicalFormFieldModel {
  ClinicalFormFieldModel({
    this.key,
    this.type,
    this.label,
    this.labelAr,
    this.labelHe,
    this.required = false,
    this.options,
  });

  factory ClinicalFormFieldModel.fromJson(Map<String, dynamic> json) {
    return ClinicalFormFieldModel(
      key: json['key'] as String?,
      type: json['type'] as String?,
      label: json['label'] as String?,
      labelAr: json['label_ar'] as String?,
      labelHe: json['label_he'] as String?,
      required: json['required'] == true,
      options: (json['options'] as List?)?.map((item) => '$item').toList(),
    );
  }

  final String? key;
  final String? type;
  final String? label;
  final String? labelAr;
  final String? labelHe;
  final bool required;
  final List<String>? options;

  String localizedLabel(String languageCode) {
    if (languageCode == 'ar' && (labelAr?.isNotEmpty ?? false)) {
      return labelAr!;
    }
    if (languageCode == 'he' && (labelHe?.isNotEmpty ?? false)) {
      return labelHe!;
    }
    return label ?? key ?? '';
  }
}

class ClinicalFormSubmissionModel {
  ClinicalFormSubmissionModel({
    this.id,
    this.form,
    this.status,
    this.visitId,
    this.reviewedAt,
    this.createdAt,
    this.updatedAt,
    this.answers = const {},
    this.notes,
  });

  factory ClinicalFormSubmissionModel.fromJson(Map<String, dynamic> json) {
    final form = json['form'];
    return ClinicalFormSubmissionModel(
      id: _asInt(json['id']),
      form: form is Map<String, dynamic>
          ? ClinicalFormModel.fromJson(form)
          : null,
      status: json['status'] as String?,
      visitId: _asInt(json['visit_id']),
      reviewedAt: json['reviewed_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      answers: _parseAnswers(json['answers']),
      notes: json['notes'] as String?,
    );
  }

  final int? id;
  final ClinicalFormModel? form;
  final String? status;
  final int? visitId;
  final String? reviewedAt;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic> answers;
  final String? notes;
}

int? _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

Map<String, dynamic> _parseAnswers(dynamic raw) {
  if (raw is Map<String, dynamic>) return raw;
  if (raw is List) {
    final merged = <String, dynamic>{};
    for (final item in raw) {
      if (item is Map<String, dynamic>) {
        merged.addAll(item);
      } else if (item is String) {
        final decoded = _decodeAnswerString(item);
        if (decoded != null) merged.addAll(decoded);
      }
    }
    return merged;
  }
  if (raw is String) return _decodeAnswerString(raw) ?? {};
  return {};
}

Map<String, dynamic>? _decodeAnswerString(String value) {
  try {
    final decoded = jsonDecode(value);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on Object {
    return null;
  }
}
