import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mealhub/core/constants/app_assets.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool isVisible;
  final VoidCallback onToggle;
  final ValueChanged<String>? onChanged;

  const PasswordField({
    super.key,
    required this.controller,
    required this.isVisible,
    required this.onToggle,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 63,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: TextField(
        controller: controller,
        obscureText: !isVisible,
        onChanged: onChanged,
        textAlignVertical: TextAlignVertical.center,
        style: AppTheme.authBody(
          color: AppColors.blackTextColor,
          size: 16,
        ),
        decoration: InputDecoration(
          hintText: AppStrings.enterPassword,
          hintStyle: AppTheme.authBody(color: AppColors.greyText, size: 16),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SvgPicture.asset(
              AppAssets.lockIcon,
              width: 20,
              height: 20,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 60,
            minHeight: 63,
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: IconButton(
              onPressed: onToggle,
              icon: SvgPicture.asset(
                isVisible
                    ? AppAssets.eyeIcon
                    : AppAssets.eyeOffIcon,
                width: 20,
                height: 20,
              ),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 63,
          ),
        ),
      ),
    );
  }
}
