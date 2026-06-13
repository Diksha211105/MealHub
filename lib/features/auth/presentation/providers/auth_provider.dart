import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/services/local_storage.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/register_datasource.dart';
import '../../data/datasources/register_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/register_user.dart';

/// ---------------- STATE ----------------
class AuthState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  final bool isPasswordVisible;
  final String username;
  final String password;

  const AuthState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.isPasswordVisible = false,
    this.username = '',
    this.password = '',
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    bool? isSuccess,
    bool? isPasswordVisible,
    String? username,
    String? password,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      isSuccess: isSuccess ?? this.isSuccess,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  /// reset helper (production practice)
  AuthState reset() => const AuthState();
}

/// ---------------- PROVIDERS ----------------

final localStorageProvider = Provider<LocalStorage>((ref) => LocalStorage());

final dioProvider = Provider<DioClient>(
  (ref) => DioClient(ref.read(localStorageProvider)),
);

final remoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSource(ref.read(dioProvider)),
);

final registerDataSourceProvider = Provider<RegisterDataSource>(
  (ref) => RegisterRemoteDataSource(ref.read(dioProvider)),
);

final repositoryProvider = Provider<AuthRepositoryImpl>(
  (ref) => AuthRepositoryImpl(
    ref.read(remoteDataSourceProvider),
    ref.read(registerDataSourceProvider),
    ref.read(localStorageProvider),
  ),
);

final loginUseCaseProvider = Provider<LoginUser>(
  (ref) => LoginUser(ref.read(repositoryProvider)),
);

final registerUserProvider = Provider<RegisterUser>(
  (ref) => RegisterUser(ref.read(repositoryProvider)),
);

/// ---------------- NOTIFIER ----------------

class AuthNotifier extends Notifier<AuthState> {
  late final LoginUser loginUser;

  @override
  AuthState build() {
    loginUser = ref.read(loginUseCaseProvider);
    return const AuthState();
  }

  void updateUsername(String value) {
    state = state.copyWith(username: value, clearError: true);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value, clearError: true);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  Future<void> login() async {
    final username = state.username.trim();
    final password = state.password.trim();

    if (username.isEmpty || password.isEmpty) {
      state = state.copyWith(error: AppStrings.fillAllFields);
      return;
    }

    try {
      state = state.copyWith(
        isLoading: true,
        clearError: true,
        isSuccess: false,
      );

      await loginUser(username, password);

      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _mapError(e));
    }
  }

  /// 🔥 production-level error mapping
  String _mapError(Object e) {
    if (e is SocketException) {
      return AppStrings.noInternetConnection;
    }

    final rawMessage = e.toString().trim();
    if (rawMessage.contains('SocketException')) {
      return AppStrings.noInternetConnection;
    }

    final message = rawMessage.replaceAll('Exception: ', '');
    return message.isEmpty ? AppStrings.somethingWentWrong : message;
  }

  /// reset state after success/navigation
  void reset() {
    state = const AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class RegisterState {
  const RegisterState({
    this.step = 1,
    this.fullName = '',
    this.phone = '',
    this.email = '',
    this.dob = '',
    this.username = '',
    this.password = '',
    this.otpDigits = const ['', '', '', '', '', ''],
    this.otpSecondsRemaining = 30,
    this.isPasswordVisible = false,
    this.showStep1Errors = false,
    this.showStep2Errors = false,
    this.showStep3Errors = false,
    this.isLoading = false,
    this.error,
    this.successMessage,
    this.isSuccess = false,
  });

  final int step;
  final String fullName;
  final String phone;
  final String email;
  final String dob;
  final String username;
  final String password;
  final List<String> otpDigits;
  final int otpSecondsRemaining;
  final bool isPasswordVisible;
  final bool showStep1Errors;
  final bool showStep2Errors;
  final bool showStep3Errors;
  final bool isLoading;
  final String? error;
  final String? successMessage;
  final bool isSuccess;

  String get otp => otpDigits.join();

  RegisterState copyWith({
    int? step,
    String? fullName,
    String? phone,
    String? email,
    String? dob,
    String? username,
    String? password,
    List<String>? otpDigits,
    int? otpSecondsRemaining,
    bool? isPasswordVisible,
    bool? showStep1Errors,
    bool? showStep2Errors,
    bool? showStep3Errors,
    bool? isLoading,
    String? error,
    bool clearError = false,
    String? successMessage,
    bool clearSuccessMessage = false,
    bool? isSuccess,
  }) {
    return RegisterState(
      step: step ?? this.step,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      dob: dob ?? this.dob,
      username: username ?? this.username,
      password: password ?? this.password,
      otpDigits: otpDigits ?? this.otpDigits,
      otpSecondsRemaining: otpSecondsRemaining ?? this.otpSecondsRemaining,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      showStep1Errors: showStep1Errors ?? this.showStep1Errors,
      showStep2Errors: showStep2Errors ?? this.showStep2Errors,
      showStep3Errors: showStep3Errors ?? this.showStep3Errors,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      successMessage: clearSuccessMessage
          ? null
          : successMessage ?? this.successMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class RegisterNotifier extends Notifier<RegisterState> {
  static final DateFormat _dobFormat = DateFormat('dd-MM-yyyy');

  late final RegisterUser _registerUser;
  Timer? _otpTimer;

  @override
  RegisterState build() {
    _registerUser = ref.read(registerUserProvider);
    ref.onDispose(() => _otpTimer?.cancel());
    return const RegisterState();
  }

  void updateFullName(String value) {
    state = state.copyWith(
      fullName: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void updatePhone(String value) {
    state = state.copyWith(
      phone: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void updateEmail(String value) {
    state = state.copyWith(
      email: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void updateDob(String value) {
    state = state.copyWith(
      dob: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void updateUsername(String value) {
    state = state.copyWith(
      username: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void updatePassword(String value) {
    state = state.copyWith(
      password: value,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  void updateOtpDigit(int index, String value) {
    final nextDigits = [...state.otpDigits];
    nextDigits[index] = value;
    state = state.copyWith(
      otpDigits: nextDigits,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  void fillOtp(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final nextDigits = List<String>.filled(6, '');

    for (var i = 0; i < digits.length && i < nextDigits.length; i++) {
      nextDigits[i] = digits[i];
    }

    state = state.copyWith(
      otpDigits: nextDigits,
      clearError: true,
      clearSuccessMessage: true,
    );
  }

  String? validateName() {
    final value = state.fullName.trim();
    if (value.isEmpty) return AppStrings.studentNameRequired;
    if (value.length < 3) return AppStrings.validFullName;
    return null;
  }

  String? validatePhone() {
    final digits = state.phone.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return AppStrings.phoneRequired;
    if (digits.length < 10) return AppStrings.validPhone;
    return null;
  }

  String? validateEmail() {
    final value = state.email.trim();
    if (value.isEmpty) return AppStrings.emailRequired;
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value)) return AppStrings.validEmail;
    return null;
  }

  String? validateDob() {
    final value = state.dob.trim();
    if (value.isEmpty) return AppStrings.dobRequired;

    try {
      final date = _dobFormat.parseStrict(value);
      if (date.isAfter(DateTime.now())) {
        return AppStrings.dobFuture;
      }
    } on FormatException {
      return AppStrings.dobFormat;
    }

    return null;
  }

  String? validateUsername() {
    final value = state.username.trim();
    if (value.isEmpty) return AppStrings.usernameRequired;
    if (value.length < 4) return AppStrings.usernameLength;
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
      return AppStrings.usernameAllowed;
    }
    return null;
  }

  String? validatePassword() {
    final value = state.password;
    if (value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < 6) return AppStrings.passwordLength;
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return AppStrings.passwordUppercase;
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return AppStrings.passwordNumber;
    }
    return null;
  }

  String? validateOtp() {
    final otp = state.otp;
    if (otp.length != 6 || otp.contains(RegExp(r'[^0-9]'))) {
      return AppStrings.otpIncomplete;
    }
    return null;
  }

  bool get isStep1Valid =>
      validateName() == null &&
      validatePhone() == null &&
      validateEmail() == null &&
      validateDob() == null;

  bool get isStep2Valid =>
      validateUsername() == null && validatePassword() == null;

  bool get isStep3Valid => validateOtp() == null;

  bool canProceed(int step) {
    return switch (step) {
      1 => isStep1Valid,
      2 => isStep2Valid,
      3 => isStep3Valid,
      _ => false,
    };
  }

  Future<void> handleNext() async {
    if (state.isLoading) {
      return;
    }

    if (state.step == 1) {
      state = state.copyWith(showStep1Errors: true, clearError: true);
      if (isStep1Valid) {
        state = state.copyWith(step: 2);
      }
      return;
    }

    if (state.step == 2) {
      state = state.copyWith(showStep2Errors: true, clearError: true);
      if (!isStep2Valid) {
        return;
      }
      await _requestOtpAndContinue();
      return;
    }

    if (state.step == 3) {
      state = state.copyWith(showStep3Errors: true, clearError: true);
      if (!isStep3Valid) {
        return;
      }
      await _completeRegistration();
    }
  }

  Future<void> resendOtp() async {
    if (state.isLoading || state.otpSecondsRemaining > 0) {
      return;
    }
    await _requestOtp(showSuccessMessage: true);
  }

  void prevStep() {
    if (state.step == 3) {
      _resetOtpTimer();
    }

    if (state.step > 1) {
      state = state.copyWith(
        step: state.step - 1,
        clearError: true,
        clearSuccessMessage: true,
      );
    }
  }

  void reset() {
    _resetOtpTimer();
    state = const RegisterState();
  }

  Future<void> _requestOtpAndContinue() async {
    final didSucceed = await _requestOtp();
    if (didSucceed) {
      state = state.copyWith(step: 3);
    }
  }

  Future<void> _completeRegistration() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccessMessage: true,
      isSuccess: false,
    );

    try {
      await _registerUser.register(
        fullName: state.fullName.trim(),
        phone: state.phone.trim(),
        email: state.email.trim(),
        dob: state.dob.trim(),
        username: state.username.trim(),
        password: state.password,
        otp: state.otp,
      );

      _resetOtpTimer();
      state = state.copyWith(
        isLoading: false,
        successMessage: AppStrings.accountCreated,
        isSuccess: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _mapError(e));
    }
  }

  Future<bool> _requestOtp({bool showSuccessMessage = false}) async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccessMessage: true,
      isSuccess: false,
    );

    try {
      await _registerUser.requestOtp(
        fullName: state.fullName.trim(),
        phone: state.phone.trim(),
        email: state.email.trim(),
        dob: state.dob.trim(),
        username: state.username.trim(),
        password: state.password,
      );

      final nextState = state.copyWith(
        isLoading: false,
        successMessage: showSuccessMessage ? AppStrings.otpSentSuccess : null,
      );
      state = showSuccessMessage
          ? nextState
          : nextState.copyWith(clearSuccessMessage: true);
      _startOtpTimer();
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: _mapError(e));
      return false;
    }
  }

  void _startOtpTimer() {
    _otpTimer?.cancel();
    state = state.copyWith(otpSecondsRemaining: 30);

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.otpSecondsRemaining <= 1) {
        timer.cancel();
        state = state.copyWith(otpSecondsRemaining: 0);
        return;
      }

      state = state.copyWith(
        otpSecondsRemaining: state.otpSecondsRemaining - 1,
      );
    });
  }

  void _resetOtpTimer() {
    _otpTimer?.cancel();
    _otpTimer = null;
    state = state.copyWith(otpSecondsRemaining: 30);
  }

  String _mapError(Object e) {
    if (e is SocketException) {
      return AppStrings.noInternetConnection;
    }

    final rawMessage = e.toString().trim();
    if (rawMessage.contains('SocketException')) {
      return AppStrings.noInternetConnection;
    }

    final message = rawMessage.replaceAll('Exception: ', '');
    return message.isEmpty ? AppStrings.somethingWentWrong : message;
  }
}

final registerProvider = NotifierProvider<RegisterNotifier, RegisterState>(
  RegisterNotifier.new,
);

class ForgotPasswordState {
  const ForgotPasswordState({
    this.step = 1,
    this.phone = '',
    this.dob = '',
    this.newPassword = '',
    this.confirmPassword = '',
    this.otpDigits = const ['', '', '', '', '', ''],
    this.otpSecondsRemaining = 30,
    this.isNewPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.showStep1Errors = false,
    this.showStep2Errors = false,
    this.showStep3Errors = false,
    this.successMessage,
    this.isSuccess = false,
  });

  final int step;
  final String phone;
  final String dob;
  final String newPassword;
  final String confirmPassword;
  final List<String> otpDigits;
  final int otpSecondsRemaining;
  final bool isNewPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool showStep1Errors;
  final bool showStep2Errors;
  final bool showStep3Errors;
  final String? successMessage;
  final bool isSuccess;

  String get otp => otpDigits.join();

  ForgotPasswordState copyWith({
    int? step,
    String? phone,
    String? dob,
    String? newPassword,
    String? confirmPassword,
    List<String>? otpDigits,
    int? otpSecondsRemaining,
    bool? isNewPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? showStep1Errors,
    bool? showStep2Errors,
    bool? showStep3Errors,
    String? successMessage,
    bool clearSuccessMessage = false,
    bool? isSuccess,
  }) {
    return ForgotPasswordState(
      step: step ?? this.step,
      phone: phone ?? this.phone,
      dob: dob ?? this.dob,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      otpDigits: otpDigits ?? this.otpDigits,
      otpSecondsRemaining: otpSecondsRemaining ?? this.otpSecondsRemaining,
      isNewPasswordVisible:
          isNewPasswordVisible ?? this.isNewPasswordVisible,
      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      showStep1Errors: showStep1Errors ?? this.showStep1Errors,
      showStep2Errors: showStep2Errors ?? this.showStep2Errors,
      showStep3Errors: showStep3Errors ?? this.showStep3Errors,
      successMessage: clearSuccessMessage
          ? null
          : successMessage ?? this.successMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class ForgotPasswordNotifier extends Notifier<ForgotPasswordState> {
  static final DateFormat _dobFormat = DateFormat('dd-MM-yyyy');
  static const _mockOtp = '123456';

  Timer? _otpTimer;

  @override
  ForgotPasswordState build() {
    ref.onDispose(() => _otpTimer?.cancel());
    return const ForgotPasswordState();
  }

  void updatePhone(String value) {
    state = state.copyWith(phone: value, clearSuccessMessage: true);
  }

  void updateDob(String value) {
    state = state.copyWith(dob: value, clearSuccessMessage: true);
  }

  void updateNewPassword(String value) {
    state = state.copyWith(newPassword: value, clearSuccessMessage: true);
  }

  void updateConfirmPassword(String value) {
    state = state.copyWith(confirmPassword: value, clearSuccessMessage: true);
  }

  void toggleNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordVisible: !state.isNewPasswordVisible,
    );
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
  }

  void updateOtpDigit(int index, String value) {
    final nextDigits = [...state.otpDigits];
    nextDigits[index] = value;
    state = state.copyWith(otpDigits: nextDigits, clearSuccessMessage: true);
  }

  void fillOtp(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    final nextDigits = List<String>.filled(6, '');

    for (var i = 0; i < digits.length && i < nextDigits.length; i++) {
      nextDigits[i] = digits[i];
    }

    state = state.copyWith(otpDigits: nextDigits, clearSuccessMessage: true);
  }

  String? validatePhone() {
    final digits = state.phone.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return AppStrings.phoneRequired;
    if (digits.length < 10) return AppStrings.validPhone;
    return null;
  }

  String? validateDob() {
    final value = state.dob.trim();
    if (value.isEmpty) return AppStrings.dobRequired;

    try {
      final date = _dobFormat.parseStrict(value);
      if (date.isAfter(DateTime.now())) {
        return AppStrings.dobFuture;
      }
    } on FormatException {
      return AppStrings.dobFormat;
    }

    return null;
  }

  String? validateOtp() {
    final otp = state.otp;
    if (otp.length != 6 || otp.contains(RegExp(r'[^0-9]'))) {
      return AppStrings.otpIncomplete;
    }
    if (otp != _mockOtp) {
      return AppStrings.mockOtpInvalid;
    }
    return null;
  }

  String? validateNewPassword() {
    final value = state.newPassword;
    if (value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < 6) return AppStrings.passwordLength;
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return AppStrings.passwordUppercase;
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return AppStrings.passwordNumber;
    }
    return null;
  }

  String? validateConfirmPassword() {
    final value = state.confirmPassword;
    if (value.isEmpty) return AppStrings.confirmPasswordRequired;
    if (value != state.newPassword) {
      return AppStrings.passwordsDoNotMatch;
    }
    return null;
  }

  bool get isStep1Valid => validatePhone() == null && validateDob() == null;
  bool get isStep2Valid => validateOtp() == null;
  bool get isStep3Valid =>
      validateNewPassword() == null && validateConfirmPassword() == null;

  bool canProceed(int step) {
    return switch (step) {
      1 => isStep1Valid,
      2 => isStep2Valid,
      3 => isStep3Valid,
      _ => false,
    };
  }

  void handleBackStep() {
    if (state.step == 2) {
      _resetOtpTimer();
    }

    if (state.step > 1) {
      state = state.copyWith(step: state.step - 1, clearSuccessMessage: true);
    }
  }

  void handleNext() {
    if (state.step == 1) {
      state = state.copyWith(showStep1Errors: true);
      if (isStep1Valid) {
        _startOtpTimer();
        state = state.copyWith(step: 2);
      }
      return;
    }

    if (state.step == 2) {
      state = state.copyWith(showStep2Errors: true);
      if (isStep2Valid) {
        state = state.copyWith(step: 3);
      }
      return;
    }

    state = state.copyWith(showStep3Errors: true);
    if (isStep3Valid) {
      _completePasswordReset();
    }
  }

  void resendOtp() {
    if (state.otpSecondsRemaining == 0) {
      _startOtpTimer();
    }
  }

  void clearSuccess() {
    state = state.copyWith(clearSuccessMessage: true, isSuccess: false);
  }

  void _completePasswordReset() {
    _resetOtpTimer();
    state = state.copyWith(
      step: 1,
      phone: '',
      dob: '',
      newPassword: '',
      confirmPassword: '',
      otpDigits: List<String>.filled(6, ''),
      showStep1Errors: false,
      showStep2Errors: false,
      showStep3Errors: false,
      successMessage: AppStrings.passwordUpdated,
      isSuccess: true,
    );
  }

  void _startOtpTimer() {
    _otpTimer?.cancel();
    state = state.copyWith(otpSecondsRemaining: 30);

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.otpSecondsRemaining <= 1) {
        timer.cancel();
        state = state.copyWith(otpSecondsRemaining: 0);
        return;
      }

      state = state.copyWith(
        otpSecondsRemaining: state.otpSecondsRemaining - 1,
      );
    });
  }

  void _resetOtpTimer() {
    _otpTimer?.cancel();
    _otpTimer = null;
    state = state.copyWith(otpSecondsRemaining: 30);
  }
}

final forgotPasswordProvider =
    NotifierProvider<ForgotPasswordNotifier, ForgotPasswordState>(
      ForgotPasswordNotifier.new,
    );
