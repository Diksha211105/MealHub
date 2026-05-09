import 'package:flutter/material.dart';

import '../providers/auth_provider.dart';
import 'otp_input.dart';
import 'register_step1.dart';
import 'register_step2.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({
    super.key,
    required this.step,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.dobController,
    required this.usernameController,
    required this.passwordController,
    required this.otpControllers,
    required this.focusNodes,
    required this.registerState,
    required this.registerNotifier,
    required this.onPickDob,
  });

  final int step;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController dobController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final List<TextEditingController> otpControllers;
  final List<FocusNode> focusNodes;
  final RegisterState registerState;
  final RegisterNotifier registerNotifier;
  final VoidCallback onPickDob;

  @override
  Widget build(BuildContext context) {
    if (step == 1) {
      return RegisterStep1(
        nameController: nameController,
        phoneController: phoneController,
        emailController: emailController,
        dobController: dobController,
        nameError: registerState.showStep1Errors
            ? registerNotifier.validateName()
            : null,
        phoneError: registerState.showStep1Errors
            ? registerNotifier.validatePhone()
            : null,
        emailError: registerState.showStep1Errors
            ? registerNotifier.validateEmail()
            : null,
        dobError: registerState.showStep1Errors
            ? registerNotifier.validateDob()
            : null,
        onNameChanged: registerNotifier.updateFullName,
        onPhoneChanged: registerNotifier.updatePhone,
        onEmailChanged: registerNotifier.updateEmail,
        onPickDob: onPickDob,
      );
    }

    if (step == 2) {
      return RegisterStep2(
        usernameController: usernameController,
        passwordController: passwordController,
        passwordValue: registerState.password,
        isPasswordVisible: registerState.isPasswordVisible,
        usernameError: registerState.showStep2Errors
            ? registerNotifier.validateUsername()
            : null,
        passwordError: registerState.showStep2Errors
            ? registerNotifier.validatePassword()
            : null,
        onUsernameChanged: registerNotifier.updateUsername,
        onPasswordChanged: registerNotifier.updatePassword,
        onTogglePasswordVisibility: registerNotifier.togglePasswordVisibility,
      );
    }

    return OtpInput(
      otpControllers: otpControllers,
      focusNodes: focusNodes,
      otpSecondsRemaining: registerState.otpSecondsRemaining,
      otpError: registerState.showStep3Errors
          ? registerNotifier.validateOtp()
          : null,
      onOtpChanged: registerNotifier.updateOtpDigit,
      onOtpAutoFill: registerNotifier.fillOtp,
      onResendOtp: () {
        registerNotifier.resendOtp();
      },
    );
  }
}
