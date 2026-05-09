import 'package:mealhub/core/services/local_storage.dart';

class AuthLocalDataSource {
  const AuthLocalDataSource(this.localStorage);

  final LocalStorage localStorage;

  Future<void> saveToken(String token) {
    return localStorage.saveToken(token);
  }

  Future<String?> getToken() {
    return localStorage.getToken();
  }
}
