import '../models/register_request_model.dart';

abstract class RegisterDataSource {
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
  });

  Future<void> register(RegisterRequestModel request);
}
