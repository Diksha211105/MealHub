import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterFooter extends StatelessWidget {
  const RegisterFooter({super.key, required this.onLoginTap});

  final VoidCallback onLoginTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.alreadyHaveAccount,
          style: AppTheme.authBody(),
        ),
        GestureDetector(
          onTap: onLoginTap,
          child: Text(
            AppStrings.login,
            style: AppTheme.authBody(
              color: AppColors.orangeText,
              weight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
