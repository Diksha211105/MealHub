import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mealhub/core/network/dio_client.dart';
import 'package:mealhub/core/services/local_storage.dart';
import 'package:mealhub/features/auth/data/datasources/auth_remote_datasource.dart';

class _FakeLocalStorage extends LocalStorage {
  @override
  Future<String?> getToken() async => null;

  @override
  Future<void> saveToken(String token) async {}

  @override
  Future<void> clearToken() async {}
}

void main() {
  group('AuthRemoteDataSource.login', () {
    test('sends email when identifier is an email address', () async {
      final client = DioClient(_FakeLocalStorage());
      Map<String, dynamic>? capturedBody;

      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedBody = Map<String, dynamic>.from(options.data as Map);
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'access_token': 'real-token',
                  'userId': '42',
                },
              ),
            );
          },
        ),
      );

      final dataSource = AuthRemoteDataSource(client);
      final response = await dataSource.login('diksha@example.com', 'Secret123!');

      expect(capturedBody, {
        'email': 'diksha@example.com',
        'password': 'Secret123!',
      });
      expect(response.token, 'real-token');
      expect(response.userId, '42');
    });

    test('sends username when identifier is not an email address', () async {
      final client = DioClient(_FakeLocalStorage());
      Map<String, dynamic>? capturedBody;

      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedBody = Map<String, dynamic>.from(options.data as Map);
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'token': 'real-token',
                  'user_id': '99',
                },
              ),
            );
          },
        ),
      );

      final dataSource = AuthRemoteDataSource(client);
      final response = await dataSource.login('diksha_user', 'Secret123!');

      expect(capturedBody, {
        'username': 'diksha_user',
        'password': 'Secret123!',
      });
      expect(response.token, 'real-token');
      expect(response.userId, '99');
    });

    test('throws when successful response does not include a token', () async {
      final client = DioClient(_FakeLocalStorage());

      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'message': 'ok',
                },
              ),
            );
          },
        ),
      );

      final dataSource = AuthRemoteDataSource(client);

      expect(
        () => dataSource.login('diksha@example.com', 'Secret123!'),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Login response did not include a token'),
          ),
        ),
      );
    });

    test('maps backend detail for unauthorized responses', () async {
      final client = DioClient(_FakeLocalStorage());

      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 401,
                  data: {
                    'detail': 'Invalid email or password',
                  },
                ),
                type: DioExceptionType.badResponse,
              ),
            );
          },
        ),
      );

      final dataSource = AuthRemoteDataSource(client);

      expect(
        () => dataSource.login('wrong@example.com', 'WrongPassword123!'),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Invalid email or password'),
          ),
        ),
      );
    });
  });
}
