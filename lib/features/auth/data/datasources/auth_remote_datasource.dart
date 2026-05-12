import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';

class AuthRemoteDataSource {
  final DioClient client;

  AuthRemoteDataSource(this.client);

  Future<AuthResponseModel> login(String username, String password) async {
    try {
      final identifier = username.trim();
      final requestData = <String, dynamic>{
        'password': password,
      };

      if (identifier.contains('@')) {
        requestData['email'] = identifier;
      } else {
        requestData['username'] = identifier;
      }

      final response = await client.dio.post(
        ApiEndpoints.login,
        data: requestData,
      );

      if (response.data == null) {
        throw Exception('Invalid response from server');
      }

      final authResponse = AuthResponseModel.fromJson(_asMap(response.data));
      if (authResponse.token.isEmpty) {
        throw Exception('Login response did not include a token');
      }

      return authResponse;
    } on DioException catch (e) {
      if (e.response != null) {
        final responseData = e.response?.data;
        final message = responseData is Map
            ? (responseData['detail'] ??
                      responseData['message'] ??
                      responseData['error'] ??
                      'Server error occurred')
                  .toString()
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
