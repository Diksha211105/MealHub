import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mealhub/core/constants/app_assets.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';
import 'package:mealhub/features/auth/presentation/widgets/input_field.dart';
import 'package:mealhub/features/auth/presentation/widgets/login_button.dart';
import 'package:mealhub/features/auth/presentation/widgets/password_field.dart';
import 'package:mealhub/routes/route_names.dart';

class LoginCard extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final bool isPasswordVisible;
  final VoidCallback onTogglePassword;
  final VoidCallback onLogin;
  final bool isLoading;

  const LoginCard({
    super.key,
    required this.usernameController,
    required this.passwordController,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.isPasswordVisible,
    required this.onTogglePassword,
    required this.onLogin,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(56),
          topRight: Radius.circular(56),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.03),

          Text(
            AppStrings.welcomeBack,
            style: AppTheme.authHeader(
              color: AppColors.blackTextColor,
              size: 32,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            AppStrings.loginToContinue,
            style: AppTheme.authBody(
              size: 16,
              color: AppColors.greyText,
            ),
          ),

          const SizedBox(height: 24),

          Text(
            AppStrings.username,
            style: AppTheme.authLabel(color: AppColors.blackTextColor),
          ),
          const SizedBox(height: 12),

          InputField(
            controller: usernameController,
            hint: AppStrings.enterUsername,
            icon: AppAssets.personIcon,
            onChanged: onUsernameChanged,
          ),

          const SizedBox(height: 24),

          Text(
            AppStrings.password,
            style: AppTheme.authLabel(color: AppColors.blackTextColor),
          ),
          const SizedBox(height: 12),

          PasswordField(
            controller: passwordController,
            isVisible: isPasswordVisible,
            onToggle: onTogglePassword,
            onChanged: onPasswordChanged,
          ),

          const SizedBox(height: 16),

          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                context.push(RouteNames.forgotPassword);
              },
              child: Text(
                AppStrings.forgotPassword,
                style: AppTheme.authBody(
                  weight: FontWeight.w500,
                  color: AppColors.orangeText,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          LoginButton(onPressed: onLogin, isLoading: isLoading),

          const SizedBox(height: 14),

          Center(
            child: GestureDetector(
              onTap: () {
                context.push(RouteNames.register);
              },
              child: RichText(
                text: TextSpan(
                  text: AppStrings.newhere,
                  style: AppTheme.authBody(color: AppColors.greyText),
                  children: [
                    TextSpan(
                      text: AppStrings.register,
                      style: AppTheme.authBody(
                        weight: FontWeight.w600,
                        color: AppColors.orangeText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
