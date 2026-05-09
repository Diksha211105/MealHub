import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';

import 'register_label.dart';
import 'register_textfield.dart';

class RegisterStep2 extends StatelessWidget {
  const RegisterStep2({
    super.key,
    required this.usernameController,
    required this.passwordController,
    required this.passwordValue,
    required this.isPasswordVisible,
    required this.usernameError,
    required this.passwordError,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.onTogglePasswordVisibility,
  });

  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final String passwordValue;
  final bool isPasswordVisible;
  final String? usernameError;
  final String? passwordError;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final VoidCallback onTogglePasswordVisibility;

  @override
  Widget build(BuildContext context) {
    final hasMinLength = passwordValue.length >= 6;
    final hasNumber = RegExp(r'[0-9]').hasMatch(passwordValue);
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(passwordValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RegisterLabel(AppStrings.username),
        const SizedBox(height: 8),
        RegisterTextField(
          controller: usernameController,
          hint: AppStrings.chooseUsername,
          prefixIcon: Icons.person_outline,
          onChanged: onUsernameChanged,
          errorText: usernameError,
        ),
        const SizedBox(height: 20),
        const RegisterLabel(AppStrings.password),
        const SizedBox(height: 8),
        RegisterTextField(
          controller: passwordController,
          hint: AppStrings.createStrongPassword,
          prefixIcon: Icons.lock_outline,
          suffixIcon: isPasswordVisible
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          obscureText: !isPasswordVisible,
          onSuffixTap: onTogglePasswordVisibility,
          onChanged: onPasswordChanged,
          errorText: passwordError,
        ),
        const SizedBox(height: 16),
        _RegisterRequirement(
          text: AppStrings.passwordRequirementLength,
          isMet: hasMinLength,
        ),
        const SizedBox(height: 6),
        _RegisterRequirement(
          text: AppStrings.passwordRequirementNumber,
          isMet: hasNumber,
        ),
        const SizedBox(height: 6),
        _RegisterRequirement(
          text: AppStrings.passwordRequirementUppercase,
          isMet: hasUppercase,
        ),
      ],
    );
  }
}

class _RegisterRequirement extends StatelessWidget {
  const _RegisterRequirement({
    required this.text,
    required this.isMet,
  });

  final String text;
  final bool isMet;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isMet ? AppColors.orangeText : AppColors.transparent,
            border: Border.all(
              color: isMet
                  ? AppColors.orangeText
                  : AppColors.authNeutralBorder,
              width: 1,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: AppTheme.authCaption(
            color: isMet ? AppColors.orangeText : AppColors.authTextMuted,
          ),
        ),
      ],
    );
  }
}
