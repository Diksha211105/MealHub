import '../repositories/auth_repository.dart';

class RegisterUser {
  RegisterUser(this.repository);

  final AuthRepository repository;

  Future<void> requestOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName,
  }) {
    return repository.requestRegisterOtp(phone: phone, email: email, username: username, password: password, dob: dob, fullName: fullName);
  }

  Future<void> register({
    required String fullName,
    required String phone,
    required String email,
    required String dob,
    required String username,
    required String password,
    required String otp,
  }) {
    return repository.register(
      fullName: fullName,
      phone: phone,
      email: email,
      dob: dob,
      username: username,
      password: password,
      otp: otp,
    );
  }
}
