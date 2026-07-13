import 'package:json_annotation/json_annotation.dart';

part 'add_family_member_request_body.g.dart';

@JsonSerializable()
class AddFamilyMemberRequestBody {
  AddFamilyMemberRequestBody({
    required this.fullName,
    required this.relationship,
    required this.dateOfBirth,
    required this.gender,
    required this.phone,
    required this.bloodType,
    required this.allergies,
    required this.nationalId,
    this.relation,
    this.notes,
  });
  @JsonKey(name: 'full_name')
  final String fullName;
  final String relationship;
  @JsonKey(name: 'date_of_birth')
  final String dateOfBirth;
  final String gender;
  final String phone;
  @JsonKey(name: 'blood_type')
  final String bloodType;
  final String allergies;
  @JsonKey(name: 'national_id')
  final String nationalId;
  final String? relation;
  final String? notes;

  Map<String, dynamic> toJson() => _$AddFamilyMemberRequestBodyToJson(this);
}
