import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const LoginButton({
    super.key,
    required this.onPressed,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed, // 🔥 prevent multiple taps
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: isLoading
              ? const CircularProgressIndicator(
                  color: AppColors.whiteTextColor,
                )
              : Text(
                  AppStrings.login,
                  style: GoogleFonts.poppins(
                    color: AppColors.whiteTextColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
      ),
    );
  }
}
