import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/register_datasource.dart';
import '../../../../core/services/local_storage.dart';
import '../models/register_request_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final RegisterDataSource registerDataSource;
  final LocalStorage localStorage;

  AuthRepositoryImpl(
    this.remoteDataSource,
    this.registerDataSource,
    this.localStorage,
  );

  @override
  Future<void> login(String username, String password) async {
    try {
      final response = await remoteDataSource.login(username, password);

      /// 🔥 Save token safely
      await localStorage.saveToken(response.token);
    } catch (e) {
      /// 🔥 Pass clean error upward
      throw Exception(e.toString().replaceAll("Exception: ", ""));
    }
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
    try {
      await registerDataSource.requestRegisterOtp(phone: phone, email: email,username: username,password: password, dob: dob, fullName: fullName);
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  @override
  Future<void> register({
    required String fullName,
    required String phone,
    required String email,
    required String dob,
    required String username,
    required String password,
    required String otp,
  }) async {
    try {
      await registerDataSource.register(
        RegisterRequestModel(
          fullName: fullName,
          phone: phone,
          email: email,
          dob: dob,
          username: username,
          password: password,
          otp: otp,
        ),
      );
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }
}
