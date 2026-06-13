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
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(33, 32, 33, 20),
      decoration: const BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(56),
          topRight: Radius.circular(56),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.welcomeBack,
                style: AppTheme.authHeader(
                  color: AppColors.blackTextColor,
                  size: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.loginToContinue,
                style: AppTheme.authBody(
                  size: 18,
                  color: AppColors.greyText,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                AppStrings.username,
                style: AppTheme.authLabel(
                  color: AppColors.blackTextColor,
                  size: 16,
                ),
              ),
              const SizedBox(height: 8),
              InputField(
                controller: usernameController,
                hint: AppStrings.enterUsername,
                icon: AppAssets.personIcon,
                onChanged: onUsernameChanged,
              ),
              const SizedBox(height: 22),
              Text(
                AppStrings.password,
                style: AppTheme.authLabel(
                  color: AppColors.blackTextColor,
                  size: 16,
                ),
              ),
              const SizedBox(height: 8),
              PasswordField(
                controller: passwordController,
                isVisible: isPasswordVisible,
                onToggle: onTogglePassword,
                onChanged: onPasswordChanged,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    context.push(RouteNames.forgotPassword);
                  },
                  child: Text(
                    AppStrings.forgotPassword,
                    style: AppTheme.authBody(
                      color: AppColors.orangeText,
                      size: 16,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Column(
            children: [
              LoginButton(onPressed: onLogin, isLoading: isLoading),
              const SizedBox(height: 28),
              Center(
                child: GestureDetector(
                  onTap: () {
                    context.push(RouteNames.register);
                  },
                  child: RichText(
                    text: TextSpan(
                      text: AppStrings.newhere,
                      style: AppTheme.authBody(
                        color: AppColors.greyText,
                        size: 18,
                        weight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: ' ${AppStrings.register}',
                          style: AppTheme.authBody(
                            weight: FontWeight.w600,
                            color: AppColors.orangeText,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 2),
            ],
          ),
        ],
      ),
    );
  }
}
