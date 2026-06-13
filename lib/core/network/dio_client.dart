import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import '../constants/app_config.dart';
import '../services/local_storage.dart';

class DioClient {
  static const _connectTimeout = Duration(seconds: 60);
  static const _sendTimeout = Duration(seconds: 60);
  static const _receiveTimeout = Duration(seconds: 90);

  final Dio dio;
  final LocalStorage localStorage;

  DioClient(this.localStorage)
    : dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.apiBaseUrl,
          connectTimeout: _connectTimeout,
          sendTimeout: _sendTimeout,
          receiveTimeout: _receiveTimeout,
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
          debugPrint('API REQUEST HEADERS: ${options.headers}');
          debugPrint('API REQUEST BODY: ${_describeData(options.data)}');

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
          debugPrint('API ERROR TYPE: ${error.type}');
          debugPrint(
            'API ERROR BODY: ${error.response?.data ?? error.message}',
          );
          return handler.next(error);
        },
      ),
    );
  }

  static Object? _describeData(Object? data) {
    if (data is! FormData) {
      return data;
    }

    final fields = <String, dynamic>{};
    for (final field in data.fields) {
      fields[field.key] = field.value;
    }

    final files = data.files
        .map(
          (file) => {
            'field': file.key,
            'filename': file.value.filename,
            'contentType': file.value.contentType?.toString(),
          },
        )
        .toList();

    return {
      'fields': fields,
      'files': files,
    };
  }
}
