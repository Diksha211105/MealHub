import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterLabel extends StatelessWidget {
  const RegisterLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTheme.authLabel(color: AppColors.blackTextColor),
    );
  }
}
