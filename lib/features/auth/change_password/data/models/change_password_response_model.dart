class ChangePasswordResponseModel {
  ChangePasswordResponseModel({
    required this.status,
    required this.success,
  });

  factory ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordResponseModel(
      status: json['status'] ?? 0,
      success: json['success'] ?? '',
    );
  }
  final int status;
  final String success;

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'success': success,
    };
  }
}
