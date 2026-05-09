class RegisterRequestModel {
  const RegisterRequestModel({
    required this.fullName,
    required this.phone,
    required this.email,
    required this.dob,
    required this.username,
    required this.password,
    required this.otp,
  });

  final String fullName;
  final String phone;
  final String email;
  final String dob;
  final String username;
  final String password;
  final String otp;

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'phone': phone,
      'email': email,
      'dob': dob,
      'username': username,
      'password': password,
      'otp': otp,
    };
  }
}
