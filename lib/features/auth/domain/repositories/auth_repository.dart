abstract class AuthRepository {
  Future<void> login(String username, String password);
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName, 
  });
  Future<void> register({
    
    required String fullName,
    required String phone,
    required String email,
    required String dob,
    required String username,
    required String password,
    required String otp,
  });
}
