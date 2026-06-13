import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/register_request_model.dart';
import 'register_datasource.dart';

class RegisterRemoteDataSource implements RegisterDataSource {
  const RegisterRemoteDataSource(this.client);

  final DioClient client;

  void _logPayload(String label, Map<String, dynamic> payload) {
    debugPrint('========== $label ==========');
    payload.forEach((key, value) {
      debugPrint('$key: $value');
    });
    debugPrint('================================');
  }

  @override
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName,
  }) async {
    final payload = RegisterRequestModel.toOtpRequestForm(
      fullName: fullName.trim(),
      phone: phone.trim(),
      email: email.trim(),
      dob: dob.trim(),
      username: username.trim(),
      password: password.trim(),
    );

    _logPayload('REGISTER OTP REQUEST PAYLOAD', payload);

    try {
      await client.dio.post(
        ApiEndpoints.register,
        data: payload,
      );
    } on DioException catch (e) {
      debugPrint('REGISTER OTP REQUEST FAILED: ${extractErrorMessage(e)}');
      throw Exception(extractErrorMessage(e));
    } catch (e) {
      debugPrint('REGISTER OTP REQUEST FAILED: $e');
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  @override
  Future<void> register(RegisterRequestModel request) async {
    final payload = request.toApiForm();
    _logPayload('REGISTER FINAL REQUEST PAYLOAD', payload);

    try {
      await client.dio.post(
        ApiEndpoints.register,
        data: payload,
      );
    } on DioException catch (e) {
      debugPrint('REGISTER FINAL REQUEST FAILED: ${extractErrorMessage(e)}');
      throw Exception(extractErrorMessage(e));
    } catch (e) {
      debugPrint('REGISTER FINAL REQUEST FAILED: $e');
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  String extractErrorMessage(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      return (data['message'] ?? data['detail'] ?? 'Server error occurred')
          .toString();
    }

    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      return (map['message'] ?? map['detail'] ?? 'Server error occurred')
          .toString();
    }

    if (e.response != null) {
      return 'Server error occurred';
    }

    return 'No internet connection';
  }
}
