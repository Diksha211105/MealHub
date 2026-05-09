class AuthResponseModel {
  const AuthResponseModel({
    required this.token,
    required this.userId,
  });

  final String token;
  final String userId;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: (json['token'] ?? '').toString(),
      userId: (json['user_id'] ?? '').toString(),
    );
  }
}
