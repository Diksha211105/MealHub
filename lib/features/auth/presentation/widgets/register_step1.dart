import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mealhub/core/constants/app_strings.dart';

import 'register_label.dart';
import 'register_textfield.dart';

class RegisterStep1 extends StatelessWidget {
  const RegisterStep1({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.dobController,
    required this.nameError,
    required this.phoneError,
    required this.emailError,
    required this.dobError,
    required this.onNameChanged,
    required this.onPhoneChanged,
    required this.onEmailChanged,
    required this.onPickDob,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController dobController;
  final String? nameError;
  final String? phoneError;
  final String? emailError;
  final String? dobError;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<String> onEmailChanged;
  final VoidCallback onPickDob;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RegisterLabel(AppStrings.studentName),
        const SizedBox(height: 8),
        RegisterTextField(
          controller: nameController,
          hint: AppStrings.fullName,
          prefixIcon: Icons.person_outline,
          onChanged: onNameChanged,
          errorText: nameError,
        ),
        const SizedBox(height: 20),
        const RegisterLabel(AppStrings.phoneNumber),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: RegisterTextField(
                controller: phoneController,
                hint: AppStrings.phoneHint,
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-\s]')),
                ],
                onChanged: onPhoneChanged,
                errorText: phoneError,
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
        const SizedBox(height: 20),
        const RegisterLabel(AppStrings.studentEmail),
        const SizedBox(height: 8),
        RegisterTextField(
          controller: emailController,
          hint: AppStrings.studentEmailHint,
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
          onChanged: onEmailChanged,
          errorText: emailError,
        ),
        const SizedBox(height: 20),
        const RegisterLabel(AppStrings.dateOfBirth),
        const SizedBox(height: 8),
        RegisterTextField(
          controller: dobController,
          hint: AppStrings.dobHint,
          prefixIcon: Icons.calendar_today_outlined,
          suffixIcon: Icons.calendar_month,
          readOnly: true,
          onTap: onPickDob,
          onSuffixTap: onPickDob,
          errorText: dobError,
        ),
      ],
    );
  }
}
