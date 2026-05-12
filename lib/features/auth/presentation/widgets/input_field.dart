import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String icon;
  final ValueChanged<String>? onChanged;

  const InputField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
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
        onChanged: onChanged,
        textAlignVertical: TextAlignVertical.center,
        style: AppTheme.authBody(
          color: AppColors.blackTextColor,
          size: 16,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTheme.authBody(color: AppColors.greyText, size: 16),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SvgPicture.asset(icon, width: 20, height: 20),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 60,
            minHeight: 63,
          ),
        ),
      ),
    );
  }
}
