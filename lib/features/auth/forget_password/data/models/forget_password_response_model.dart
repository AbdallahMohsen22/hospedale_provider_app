class ForgetPasswordResponseModel {
  ForgetPasswordResponseModel({
    required this.status,
    required this.success,
  });

  factory ForgetPasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordResponseModel(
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
