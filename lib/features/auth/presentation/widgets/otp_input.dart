import 'package:flutter/material.dart';

import 'register_step3.dart';

class OtpInput extends StatelessWidget {
  const OtpInput({
    super.key,
    required this.otpControllers,
    required this.focusNodes,
    required this.otpSecondsRemaining,
    required this.otpError,
    required this.onOtpChanged,
    required this.onOtpAutoFill,
    required this.onResendOtp,
  });

  final List<TextEditingController> otpControllers;
  final List<FocusNode> focusNodes;
  final int otpSecondsRemaining;
  final String? otpError;
  final void Function(int index, String value) onOtpChanged;
  final ValueChanged<String> onOtpAutoFill;
  final VoidCallback onResendOtp;

  @override
  Widget build(BuildContext context) {
    return RegisterStep3(
      otpControllers: otpControllers,
      focusNodes: focusNodes,
      otpSecondsRemaining: otpSecondsRemaining,
      otpError: otpError,
      onOtpChanged: onOtpChanged,
      onOtpAutoFill: (value) {
        onOtpAutoFill(value);
        FocusScope.of(context).unfocus();
      },
      onResendOtp: onResendOtp,
    );
  }
}
