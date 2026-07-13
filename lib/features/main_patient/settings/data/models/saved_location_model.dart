import 'package:json_annotation/json_annotation.dart';

part 'saved_location_model.g.dart';

@JsonSerializable()
class SavedLocationsResponseModel {
  final bool? status;
  final String? message;
  final List<SavedLocationData>? data;

  SavedLocationsResponseModel({this.status, this.message, this.data});

  factory SavedLocationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SavedLocationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SavedLocationsResponseModelToJson(this);
}

@JsonSerializable()
class AddSavedLocationResponseModel {
  final bool? status;
  final String? message;
  final SavedLocationData? data;

  AddSavedLocationResponseModel({this.status, this.message, this.data});

  factory AddSavedLocationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddSavedLocationResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddSavedLocationResponseModelToJson(this);
}

@JsonSerializable()
class SavedLocationData {
  final int? id;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? label;
  final String? address;
  final String? latitude;
  final String? longitude;
  @JsonKey(name: 'is_default', fromJson: _boolFromIntOrBool, toJson: _boolToIntOrBool)
  final bool? isDefault;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  SavedLocationData({
    this.id,
    this.userId,
    this.label,
    this.address,
    this.latitude,
    this.longitude,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  SavedLocationData copyWith({
    int? id,
    int? userId,
    String? label,
    String? address,
    String? latitude,
    String? longitude,
    bool? isDefault,
    String? createdAt,
    String? updatedAt,
  }) {
    return SavedLocationData(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      label: label ?? this.label,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory SavedLocationData.fromJson(Map<String, dynamic> json) =>
      _$SavedLocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$SavedLocationDataToJson(this);

  static bool? _boolFromIntOrBool(dynamic val) {
    if (val is bool) return val;
    if (val is int) return val == 1;
    if (val is String) return val == '1' || val.toLowerCase() == 'true';
    return null;
  }

  static dynamic _boolToIntOrBool(bool? val) {
    return val;
  }
}
