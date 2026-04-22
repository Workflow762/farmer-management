class LoginResponse {
  final bool success;
  final String? token;
  final String? message;

  LoginResponse({
    required this.success,
    this.token,
    this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] ?? false,
      token: json['token'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'token': token,
      'message': message,
    };
  }
}
