import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/features/auth/domain/repositories/auth_repository.dart';
import 'package:mealhub/features/auth/domain/usecases/login_user.dart';
import 'package:mealhub/features/auth/presentation/providers/auth_provider.dart';

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.loginHandler});

  final Future<void> Function(String username, String password)? loginHandler;
  String? capturedUsername;
  String? capturedPassword;
  int loginCallCount = 0;

  @override
  Future<void> login(String username, String password) async {
    loginCallCount++;
    capturedUsername = username;
    capturedPassword = password;
    await loginHandler?.call(username, password);
  }

  @override
  Future<void> requestRegisterOtp({
    required String phone,
    required String email,
    required String username,
    required String password,
    required String dob,
    required String fullName,
  }) {
    throw UnimplementedError();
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
  }) {
    throw UnimplementedError();
  }
}

void main() {
  group('AuthNotifier.login', () {
    test('returns fill all fields when username or password is empty', () async {
      final repository = _FakeAuthRepository();
      final container = ProviderContainer(
        overrides: [
          loginUseCaseProvider.overrideWithValue(LoginUser(repository)),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(authProvider.notifier);

      await notifier.login();

      final state = container.read(authProvider);
      expect(state.error, AppStrings.fillAllFields);
      expect(state.isSuccess, isFalse);
      expect(state.isLoading, isFalse);
      expect(repository.loginCallCount, 0);
    });

    test('trims credentials and marks success when repository login succeeds', () async {
      final repository = _FakeAuthRepository();
      final container = ProviderContainer(
        overrides: [
          loginUseCaseProvider.overrideWithValue(LoginUser(repository)),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(authProvider.notifier);
      notifier.updateUsername('  diksha@example.com  ');
      notifier.updatePassword('  MyPassword123!  ');

      await notifier.login();

      final state = container.read(authProvider);
      expect(repository.capturedUsername, 'diksha@example.com');
      expect(repository.capturedPassword, 'MyPassword123!');
      expect(state.isSuccess, isTrue);
      expect(state.error, isNull);
      expect(state.isLoading, isFalse);
    });

    test('maps socket failures to no internet connection', () async {
      final repository = _FakeAuthRepository(
        loginHandler: (_, __) => Future<void>.error(
          const SocketException('Failed host lookup'),
        ),
      );
      final container = ProviderContainer(
        overrides: [
          loginUseCaseProvider.overrideWithValue(LoginUser(repository)),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(authProvider.notifier);
      notifier.updateUsername('diksha@example.com');
      notifier.updatePassword('MyPassword123!');

      await notifier.login();

      final state = container.read(authProvider);
      expect(state.isSuccess, isFalse);
      expect(state.error, AppStrings.noInternetConnection);
      expect(state.isLoading, isFalse);
    });

    test('surfaces backend message for unauthorized credentials', () async {
      final repository = _FakeAuthRepository(
        loginHandler: (_, __) => Future<void>.error(
          Exception('Unauthorized'),
        ),
      );
      final container = ProviderContainer(
        overrides: [
          loginUseCaseProvider.overrideWithValue(LoginUser(repository)),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(authProvider.notifier);
      notifier.updateUsername('wrong@example.com');
      notifier.updatePassword('WrongPassword123!');

      await notifier.login();

      final state = container.read(authProvider);
      expect(state.isSuccess, isFalse);
      expect(state.error, 'Unauthorized');
      expect(state.isLoading, isFalse);
    });
  });
}
