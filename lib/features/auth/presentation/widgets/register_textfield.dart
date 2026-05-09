import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterTextField extends StatelessWidget {
  const RegisterTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.onSuffixTap,
    this.onTap,
    this.onChanged,
    this.errorText,
  });

  final TextEditingController controller;
  final String hint;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final bool readOnly;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onSuffixTap;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 56,
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            readOnly: readOnly,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            onTap: onTap,
            onChanged: onChanged,
            style: AppTheme.authBody(color: AppColors.blackTextColor),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTheme.authBody(),
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(
                  prefixIcon,
                  color: AppColors.authInputHint,
                  size: 22,
                ),
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 46,
                minHeight: 46,
              ),
              suffixIcon: suffixIcon == null
                  ? null
                  : GestureDetector(
                      onTap: onSuffixTap,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Icon(
                          suffixIcon,
                          color: AppColors.authInputHint,
                          size: 22,
                        ),
                      ),
                    ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: errorText == null
                      ? AppColors.authInputBorder
                      : AppColors.authError,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: errorText == null
                      ? AppColors.orangeText
                      : AppColors.authError,
                  width: 1,
                ),
              ),
              filled: true,
              fillColor: AppColors.cardColor,
            ),
          ),
        ),
        RegisterFieldNote(note: errorText),
      ],
    );
  }
}

class RegisterFieldNote extends StatelessWidget {
  const RegisterFieldNote({super.key, this.note});

  final String? note;

  @override
  Widget build(BuildContext context) {
    if (note == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        note!,
        style: AppTheme.authCaption(color: AppColors.authError),
      ),
    );
  }
}
