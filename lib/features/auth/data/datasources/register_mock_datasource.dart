import 'dart:async';

import '../models/register_request_model.dart';
import 'register_datasource.dart';

class RegisterMockDataSource implements RegisterDataSource {
  static const _mockNetworkDelay = Duration(milliseconds: 900);
  static const _validOtp = '123456';

  @override
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName,
  }) async {
    await Future<void>.delayed(_mockNetworkDelay);

    if (phone.trim().isEmpty || email.trim().isEmpty || username.trim().isEmpty) {
      throw Exception('Phone and email are required to send OTP');
    }
  }

  @override
  Future<void> register(RegisterRequestModel request) async {
    await Future<void>.delayed(_mockNetworkDelay);

    if (request.otp != _validOtp) {
      throw Exception('Invalid OTP. Use 123456 until backend is connected');
    }
  }
}
