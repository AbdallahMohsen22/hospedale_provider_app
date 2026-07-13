class UpdateProfileResponseModel {
  UpdateProfileResponseModel({
    required this.status,
    this.success,
    this.message,
    this.data,
  });

  factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponseModel(
      status: json['status'] ?? 0,
      success: json['success']?.toString(),
      message: json['message']?.toString(),
      data: json['data'] != null
          ? UpdateProfileData.fromJson(
              json['data'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  final String status;

  /// Optional success message string from backend.
  final String? success;

  /// Optional error or info message string from backend.
  final String? message;

  /// Updated user data payload.
  final UpdateProfileData? data;

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class UpdateProfileData {
  UpdateProfileData({
    required this.id,
    this.role,
    this.name,
    this.avatar,
    this.email,
    this.phone,
    this.address,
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
    this.createdAt,
    this.updatedAt,
  });

  factory UpdateProfileData.fromJson(Map<String, dynamic> json) {
    return UpdateProfileData(
      id: json['id'] ?? 0,
      role: json['role'],
      name: json['name'],
      avatar: json['avatar'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      emailVerifiedAt: json['email_verified_at'],
      otp: json['otp']?.toString(),
      fcmDeviceToken: json['fcm_device_token'],
      status: json['status'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      loginCount: json['login_count'],
      logoutCount: json['logout_count'],
      lastLoginDate: json['last_login_date'],
      lastLogoutDate: json['last_logout_date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  final int id;
  final String? role;
  final String? name;
  final String? avatar;
  final String? email;
  final String? phone;
  final String? address;
  final String? emailVerifiedAt;
  final String? otp;
  final String? fcmDeviceToken;
  final int? status;
  final int? createdBy;
  final int? updatedBy;
  final int? loginCount;
  final int? logoutCount;
  final String? lastLoginDate;
  final String? lastLogoutDate;
  final String? createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'name': name,
      'avatar': avatar,
      'email': email,
      'phone': phone,
      'address': address,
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
    };
  }
}
