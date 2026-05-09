import 'package:dio/dio.dart';

import '../../../../core/network/dio_client.dart';
import '../models/register_request_model.dart';
import 'register_datasource.dart';

class RegisterRemoteDataSource implements RegisterDataSource {
  const RegisterRemoteDataSource(this.client);

  final DioClient client;

  @override
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
  }) async {
    throw UnimplementedError(
      'Register OTP API is not connected yet. Replace RegisterMockDataSource '
      'with RegisterRemoteDataSource after backend contract is available.',
    );
  }

  @override
  Future<void> register(RegisterRequestModel request) async {
    throw UnimplementedError(
      'Register API is not connected yet. Replace RegisterMockDataSource '
      'with RegisterRemoteDataSource after backend contract is available.',
    );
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
