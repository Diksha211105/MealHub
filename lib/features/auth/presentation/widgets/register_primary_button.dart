import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterPrimaryButton extends StatelessWidget {
  const RegisterPrimaryButton({
    super.key,
    required this.text,
    required this.isEnabled,
    required this.isLoading,
    required this.enabledGradient,
    required this.onPressed,
  });

  final String text;
  final bool isEnabled;
  final bool isLoading;
  final Gradient enabledGradient;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: isEnabled && !isLoading
            ? enabledGradient
            : AppColors.disabledButtonGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.transparent,
          shadowColor: AppColors.transparent,
          padding: EdgeInsets.zero,
          disabledBackgroundColor: AppColors.transparent,
          disabledForegroundColor: AppColors.whiteTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.whiteTextColor,
                  ),
                ),
              )
            : Text(
                text,
                style: AppTheme.authButton(),
              ),
      ),
    );
  }
}
