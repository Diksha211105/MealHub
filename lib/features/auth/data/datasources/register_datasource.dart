import '../models/register_request_model.dart';

abstract class RegisterDataSource {
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName,
  });

  Future<void> register(RegisterRequestModel request);
}
