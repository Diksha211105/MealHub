import 'package:dio/dio.dart';
import '../services/local_storage.dart';

class DioClient {
  final Dio dio;
  final LocalStorage localStorage;

  DioClient(this.localStorage)
      : dio = Dio(
          BaseOptions(
            baseUrl: "https://your-api.com/api",
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await localStorage.getToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
      ),
    );
  }
}