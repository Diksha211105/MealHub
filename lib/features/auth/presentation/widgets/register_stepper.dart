import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';

class RegisterStepper extends StatelessWidget {
  const RegisterStepper({
    super.key,
    required this.currentStep,
    this.showVerifyStep = true,
  });

  final int currentStep;
  final bool showVerifyStep;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: _RegisterStepItem(
              stepNumber: 1,
              title: AppStrings.personalInfo,
              currentStep: currentStep,
            ),
          ),
          Flexible(flex: 3, child: _RegisterStepDivider(isActive: currentStep >= 2)),
          Expanded(
            flex: 4,
            child: _RegisterStepItem(
              stepNumber: 2,
              title: AppStrings.credentials,
              currentStep: currentStep,
            ),
          ),
          if (showVerifyStep) ...[
            Flexible(
              flex: 3,
              child: _RegisterStepDivider(isActive: currentStep >= 3),
            ),
            Expanded(
              flex: 4,
              child: _RegisterStepItem(
                stepNumber: 3,
                title: AppStrings.verify,
                currentStep: currentStep,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RegisterStepItem extends StatelessWidget {
  const _RegisterStepItem({
    required this.stepNumber,
    required this.title,
    required this.currentStep,
  });

  final int stepNumber;
  final String title;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final isReached = currentStep >= stepNumber;
    final isCompleted = currentStep > stepNumber;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isReached ? null : AppColors.authStepInactive,
            gradient: isReached ? AppColors.primaryGradient : null,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: isCompleted
              ? const Icon(Icons.check, size: 18, color: AppColors.whiteTextColor)
              : Text(
                  '$stepNumber',
                  style: AppTheme.authOtpDigit(
                    color: isReached
                        ? AppColors.whiteTextColor
                        : AppColors.authStepMuted,
                  ).copyWith(fontSize: 20),
                ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.visible,
          style: AppTheme.authCaption(
            weight: FontWeight.w500,
            color: isReached ? AppColors.orangeText : AppColors.authStepMuted,
          ),
        ),
      ],
    );
  }
}

class _RegisterStepDivider extends StatelessWidget {
  const _RegisterStepDivider({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 3, right: 3, bottom: 26),
      child: Container(
        width: double.infinity,
        height: 2,
        decoration: BoxDecoration(
          color: isActive ? null : AppColors.authStepLineInactive,
          gradient: isActive ? AppColors.primaryGradient : null,
        ),
      ),
    );
  }
}
