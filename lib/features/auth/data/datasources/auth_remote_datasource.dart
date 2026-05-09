import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';

class AuthRemoteDataSource {
  static const _placeholderBaseUrl = 'https://your-api.com/api';

  final DioClient client;

  AuthRemoteDataSource(this.client);

  Future<AuthResponseModel> login(String username, String password) async {
    if (client.dio.options.baseUrl == _placeholderBaseUrl) {
      return const AuthResponseModel(
        token: 'mock-auth-token',
        userId: 'mock-user-id',
      );
    }

    try {
      final response = await client.dio.post(
        ApiEndpoints.login,
        data: {'username': username, 'password': password},
      );

      if (response.data == null) {
        throw Exception('Invalid response from server');
      }

      return AuthResponseModel.fromJson(_asMap(response.data));
    } on DioException catch (e) {
      if (e.response != null) {
        final responseData = e.response?.data;
        final message = responseData is Map
            ? (responseData['message'] ?? 'Server error occurred').toString()
            : 'Server error occurred';
        throw Exception(message);
      }

      throw Exception('No internet connection');
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    return const <String, dynamic>{};
  }
}
