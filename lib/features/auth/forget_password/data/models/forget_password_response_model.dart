class ForgetPasswordResponseModel {
  ForgetPasswordResponseModel({
    required this.status,
    required this.message,
    this.otp,
  });

  factory ForgetPasswordResponseModel.fromJson(dynamic json) {
    final map = json as Map<String, dynamic>;
    final data = map['data'] as Map<String, dynamic>?;
    return ForgetPasswordResponseModel(
      status: (map['status'] as bool?) ?? false,
      message: (map['message'] ?? '').toString(),
      otp: data?['otp']?.toString(),
    );
  }
  final bool status;
  final String message;
  final String? otp;
}
