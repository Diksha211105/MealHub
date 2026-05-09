import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterStatusBanner extends StatelessWidget {
  const RegisterStatusBanner({
    super.key,
    required this.message,
    required this.isError,
  });

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isError
            ? AppColors.authBannerErrorBackground
            : AppColors.authBannerSuccessBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isError
              ? AppColors.authError
              : AppColors.authBannerSuccessBorder,
        ),
      ),
      child: Text(
        message,
        style: AppTheme.authCaption(
          weight: FontWeight.w500,
          color: isError ? AppColors.authError : AppColors.authBannerSuccessText,
        ),
      ),
    );
  }
}
