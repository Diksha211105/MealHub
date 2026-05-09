import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';

import 'register_textfield.dart';

class RegisterStep3 extends StatelessWidget {
  const RegisterStep3({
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
    return AutofillGroup(
      child: Column(
        children: [
          Center(
            child: Text(
              AppStrings.verifyOtp,
              style: AppTheme.authTitle(color: AppColors.blackTextColor),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              AppStrings.enterOtpMessage,
              style: AppTheme.authBody(),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (index) {
              return SizedBox(
                width: 46,
                height: 51,
                child: TextField(
                  controller: otpControllers[index],
                  focusNode: focusNodes[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  maxLength: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  style: AppTheme.authOtpDigit(color: AppColors.blackTextColor),
                  onChanged: (value) {
                    if (value.length > 1) {
                      onOtpAutoFill(value);
                      return;
                    }

                    if (value.isNotEmpty) {
                      if (index < 5) {
                        focusNodes[index + 1].requestFocus();
                      }
                    } else if (index > 0) {
                      focusNodes[index - 1].requestFocus();
                    }

                    onOtpChanged(index, value);
                  },
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: AppColors.whiteTextColor,
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.authInputBorder,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.orangeText,
                        width: 1,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          RegisterFieldNote(note: otpError),
          const SizedBox(height: 32),
          Center(
            child: InkWell(
              onTap: otpSecondsRemaining == 0 ? onResendOtp : null,
              child: Text(
                otpSecondsRemaining == 0
                    ? AppStrings.resendOtp
                    : '${AppStrings.resendOtpIn} ${otpSecondsRemaining}s',
                style: AppTheme.authBody(
                  size: 14,
                  weight: FontWeight.w600,
                  color: otpSecondsRemaining == 0
                      ? AppColors.orangeText
                      : AppColors.authInputHint,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
