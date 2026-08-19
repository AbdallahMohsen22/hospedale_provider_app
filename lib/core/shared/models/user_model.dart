class UserModel {
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    this.phone,
    this.address,
    this.avatar,
    this.emailVerifiedAt,
    this.otp,
    this.fcmDeviceToken,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.loginCount,
    this.logoutCount,
    this.lastLoginDate,
    this.lastLogoutDate,
    this.role,
    this.bio,
    this.dateOfBirth,
    this.gender,
    this.bloodType,
    this.chronicConditions,
    this.lastLoginAt,
    this.idNumber,
    this.identityStatus,
    this.identityDocument,
    this.identityRejectionReason,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      role: json['role'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      address: json['address'],
      avatar: json['avatar'],
      emailVerifiedAt: json['email_verified_at'],
      otp: json['otp']?.toString(),
      fcmDeviceToken: json['fcm_device_token'],
      status: json['status']?.toString(),
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      loginCount: json['login_count'],
      logoutCount: json['logout_count'],
      lastLoginDate: json['last_login_date'],
      lastLogoutDate: json['last_logout_date'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      bio: json['bio'],
      dateOfBirth: json['date_of_birth'],
      gender: json['gender'],
      bloodType: json['blood_type'],
      chronicConditions: json['chronic_conditions'],
      lastLoginAt: json['last_login_at'],
      idNumber: json['id_number'],
      identityStatus: json['identity_status'],
      identityDocument: json['identity_document'],
      identityRejectionReason: json['identity_rejection_reason'],
    );
  }

  final int id;
  final String? role;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String? avatar;
  final String? emailVerifiedAt;
  final String? otp;
  final String? fcmDeviceToken;
  final String? status;
  final int? createdBy;
  final int? updatedBy;
  final int? loginCount;
  final int? logoutCount;
  final String? lastLoginDate;
  final String? lastLogoutDate;
  final String createdAt;
  final String updatedAt;
  final String? bio;
  final String? dateOfBirth;
  final String? gender;
  final String? bloodType;
  final String? chronicConditions;
  final String? lastLoginAt;
  final String? idNumber;
  final String? identityStatus;
  final String? identityDocument;
  final String? identityRejectionReason;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'avatar': avatar,
      'email_verified_at': emailVerifiedAt,
      'otp': otp,
      'fcm_device_token': fcmDeviceToken,
      'status': status,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'login_count': loginCount,
      'logout_count': logoutCount,
      'last_login_date': lastLoginDate,
      'last_logout_date': lastLogoutDate,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'bio': bio,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'blood_type': bloodType,
      'chronic_conditions': chronicConditions,
      'last_login_at': lastLoginAt,
      'id_number': idNumber,
      'identity_status': identityStatus,
      'identity_document': identityDocument,
      'identity_rejection_reason': identityRejectionReason,
    };
  }

  UserModel copyWith({
    int? id,
    String? role,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? avatar,
    String? emailVerifiedAt,
    String? otp,
    String? fcmDeviceToken,
    String? status,
    int? createdBy,
    int? updatedBy,
    int? loginCount,
    int? logoutCount,
    String? lastLoginDate,
    String? lastLogoutDate,
    String? createdAt,
    String? updatedAt,
    String? bio,
    String? dateOfBirth,
    String? gender,
    String? bloodType,
    String? chronicConditions,
    String? lastLoginAt,
    String? idNumber,
    String? identityStatus,
    String? identityDocument,
    String? identityRejectionReason,
  }) {
    return UserModel(
      id: id ?? this.id,
      role: role ?? this.role,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      avatar: avatar ?? this.avatar,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      otp: otp ?? this.otp,
      fcmDeviceToken: fcmDeviceToken ?? this.fcmDeviceToken,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      loginCount: loginCount ?? this.loginCount,
      logoutCount: logoutCount ?? this.logoutCount,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
      lastLogoutDate: lastLogoutDate ?? this.lastLogoutDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bio: bio ?? this.bio,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      bloodType: bloodType ?? this.bloodType,
      chronicConditions: chronicConditions ?? this.chronicConditions,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      idNumber: idNumber ?? this.idNumber,
      identityStatus: identityStatus ?? this.identityStatus,
      identityDocument: identityDocument ?? this.identityDocument,
      identityRejectionReason: identityRejectionReason ?? this.identityRejectionReason,
    );
  }
}

