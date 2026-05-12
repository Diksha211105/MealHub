import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import '../constants/app_config.dart';
import '../services/local_storage.dart';

class DioClient {
  final Dio dio;
  final LocalStorage localStorage;

  DioClient(this.localStorage)
    : dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.apiBaseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await localStorage.getToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          debugPrint('API REQUEST [${options.method}] ${options.uri}');
          debugPrint('API REQUEST BODY: ${options.data}');

          return handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint(
            'API RESPONSE [${response.statusCode}] ${response.requestOptions.uri}',
          );
          debugPrint('API RESPONSE BODY: ${response.data}');
          return handler.next(response);
        },
        onError: (error, handler) {
          debugPrint(
            'API ERROR [${error.response?.statusCode ?? 'NO_STATUS'}] ${error.requestOptions.uri}',
          );
          debugPrint(
            'API ERROR BODY: ${error.response?.data ?? error.message}',
          );
          return handler.next(error);
        },
      ),
    );
  }
}
