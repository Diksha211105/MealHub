import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/core/constants/app_strings.dart';
import 'package:mealhub/core/theme/app_theme.dart';
import 'package:mealhub/routes/route_names.dart';

import '../providers/auth_provider.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  static final DateFormat _dobFormat = DateFormat('dd-MM-yyyy');
  static const _gradient = AppColors.primaryGradient;
  static const _borderRadiusTop = BorderRadius.only(
    topLeft: Radius.circular(40),
    topRight: Radius.circular(40),
  );

  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late final List<TextEditingController> _otpControllers;
  late final List<FocusNode> _otpFocusNodes;

  @override
  void initState() {
    super.initState();
    _otpControllers = List.generate(6, (_) => TextEditingController());
    _otpFocusNodes = List.generate(6, (_) => FocusNode());
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _dobController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final node in _otpFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _syncTextController(TextEditingController controller, String value) {
    if (controller.text == value) {
      return;
    }

    controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  DateTime? _parseDob() {
    final value = _dobController.text.trim();
    if (value.isEmpty) {
      return null;
    }

    try {
      return _dobFormat.parseStrict(value);
    } on FormatException {
      return null;
    }
  }

  Future<void> _pickDob() async {
    final notifier = ref.read(forgotPasswordProvider.notifier);
    final now = DateTime.now();
    final lastDate = DateTime(now.year, now.month, now.day);
    final parsedDob = _parseDob();
    final defaultDate = DateTime(now.year - 18, now.month, now.day);
    final initialDate = parsedDob == null || parsedDob.isAfter(lastDate)
        ? defaultDate
        : parsedDob;

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: lastDate,
    );

    if (selectedDate == null) {
      return;
    }

    final formattedDob = _dobFormat.format(selectedDate);
    _dobController.text = formattedDob;
    notifier.updateDob(formattedDob);
  }

  Future<void> _showSuccessToast() async {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.transparent,
          elevation: 0,
          duration: const Duration(milliseconds: 1400),
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          content: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: AppColors.successToastGradient,
              boxShadow: const [
                BoxShadow(
                  color: AppColors.authShadow,
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryDiagonalGradient,
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    color: AppColors.whiteTextColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppStrings.passwordUpdated,
                        style: AppTheme.authButton(size: 15),
                      ),
                      Text(
                        AppStrings.passwordUpdatedSubtitle,
                        style: AppTheme.authCaption(
                          color: AppColors.authSuccessToastSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );

    await Future<void>.delayed(const Duration(milliseconds: 1150));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(forgotPasswordProvider);
    final notifier = ref.read(forgotPasswordProvider.notifier);

    _syncTextController(_phoneController, state.phone);
    _syncTextController(_dobController, state.dob);
    _syncTextController(_newPasswordController, state.newPassword);
    _syncTextController(_confirmPasswordController, state.confirmPassword);
    for (var i = 0; i < _otpControllers.length; i++) {
      _syncTextController(_otpControllers[i], state.otpDigits[i]);
    }

    ref.listen<ForgotPasswordState>(forgotPasswordProvider, (previous, next) {
      if (next.isSuccess && previous?.isSuccess != true && mounted) {
        _showSuccessToast().then((_) {
          if (mounted) {
            notifier.clearSuccess();
            context.go(RouteNames.login);
          }
        });
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _gradient),
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (state.step > 1) {
                          notifier.handleBackStep();
                        } else {
                          context.pop();
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.overlayWhite20,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColors.whiteTextColor,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      AppStrings.forgotPasswordTitle,
                      style: AppTheme.authHeader(),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: _borderRadiusTop,
                ),
                child: ClipRRect(
                  borderRadius: _borderRadiusTop,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStepper(state.step),
                        const SizedBox(height: 32),
                        if (state.step == 1) ..._buildPhoneStep(state, notifier),
                        if (state.step == 2) ..._buildOtpStep(state, notifier),
                        if (state.step == 3)
                          ..._buildPasswordStep(state, notifier),
                        const SizedBox(height: 48),
                        _buildNextButton(state, notifier),
                        const SizedBox(height: 24),
                        _buildLoginLink(),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPhoneStep(
    ForgotPasswordState state,
    ForgotPasswordNotifier notifier,
  ) {
    return [
      Text(
        AppStrings.resetPasswordTitle,
        style: AppTheme.authTitle(color: AppColors.blackTextColor),
      ),
      const SizedBox(height: 8),
      Text(
        AppStrings.resetPasswordSubtitle,
        style: AppTheme.authBody(),
      ),
      const SizedBox(height: 20),
      _buildLabel(AppStrings.phoneNumber),
      const SizedBox(height: 8),
      _buildTextField(
        controller: _phoneController,
        hint: AppStrings.phoneHint,
        prefixIcon: Icons.phone_outlined,
        keyboardType: TextInputType.phone,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-\s]')),
        ],
        onChanged: notifier.updatePhone,
        errorText: state.showStep1Errors ? notifier.validatePhone() : null,
      ),
      const SizedBox(height: 20),
      _buildLabel(AppStrings.dateOfBirth),
      const SizedBox(height: 8),
      _buildTextField(
        controller: _dobController,
        hint: AppStrings.dobHint,
        prefixIcon: Icons.calendar_today_outlined,
        suffixIcon: Icons.calendar_month,
        readOnly: true,
        onTap: _pickDob,
        onSuffixTap: _pickDob,
        errorText: state.showStep1Errors ? notifier.validateDob() : null,
      ),
    ];
  }

  List<Widget> _buildOtpStep(
    ForgotPasswordState state,
    ForgotPasswordNotifier notifier,
  ) {
    return [
      AutofillGroup(
        child: Column(
          children: [
            Center(
              child: Text(
                AppStrings.verifyOtp,
                style: AppTheme.authTitle(color: AppColors.blackTextColor),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                AppStrings.enterOtpMessage,
                textAlign: TextAlign.center,
                style: AppTheme.authBody(),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                6,
                (index) => _buildOtpBox(index, notifier),
              ),
            ),
            _buildFieldNote(
              state.showStep2Errors ? notifier.validateOtp() : null,
            ),
            const SizedBox(height: 32),
            Center(
              child: GestureDetector(
                onTap: state.otpSecondsRemaining == 0
                    ? notifier.resendOtp
                    : null,
                child: Text(
                  state.otpSecondsRemaining == 0
                      ? AppStrings.resendOtp
                      : '${AppStrings.resendOtpIn} ${state.otpSecondsRemaining}s',
                  style: AppTheme.authBody(
                    size: 14,
                    weight: FontWeight.w600,
                    color: state.otpSecondsRemaining == 0
                        ? AppColors.orangeText
                        : AppColors.authInputHint,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _buildPasswordStep(
    ForgotPasswordState state,
    ForgotPasswordNotifier notifier,
  ) {
    final password = state.newPassword;
    final hasMinLength = password.length >= 6;
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);

    return [
      Text(
        AppStrings.setNewPassword,
        style: AppTheme.authTitle(color: AppColors.blackTextColor),
      ),
      const SizedBox(height: 8),
      Text(
        AppStrings.setNewPasswordSubtitle,
        style: AppTheme.authBody(),
      ),
      const SizedBox(height: 20),
      _buildLabel(AppStrings.newPassword),
      const SizedBox(height: 8),
      _buildTextField(
        controller: _newPasswordController,
        hint: AppStrings.createStrongPassword,
        prefixIcon: Icons.lock_outline,
        suffixIcon: state.isNewPasswordVisible
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
        obscureText: !state.isNewPasswordVisible,
        onSuffixTap: notifier.toggleNewPasswordVisibility,
        onChanged: notifier.updateNewPassword,
        errorText: state.showStep3Errors ? notifier.validateNewPassword() : null,
      ),
      const SizedBox(height: 20),
      _buildLabel(AppStrings.confirmPassword),
      const SizedBox(height: 8),
      _buildTextField(
        controller: _confirmPasswordController,
        hint: AppStrings.createStrongPassword,
        prefixIcon: Icons.lock_outline,
        suffixIcon: state.isConfirmPasswordVisible
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
        obscureText: !state.isConfirmPasswordVisible,
        onSuffixTap: notifier.toggleConfirmPasswordVisibility,
        onChanged: notifier.updateConfirmPassword,
        errorText: state.showStep3Errors
            ? notifier.validateConfirmPassword()
            : null,
      ),
      const SizedBox(height: 16),
      _buildRequirement(AppStrings.passwordRequirementLength, isMet: hasMinLength),
      const SizedBox(height: 6),
      _buildRequirement(AppStrings.passwordRequirementNumber, isMet: hasNumber),
      const SizedBox(height: 6),
      _buildRequirement(
        AppStrings.passwordRequirementUppercase,
        isMet: hasUppercase,
      ),
    ];
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTheme.authLabel(color: AppColors.authTextSecondary),
    );
  }

  Widget _buildFieldNote(String? note) {
    if (note == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        note,
        style: AppTheme.authCaption(color: AppColors.authError),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData prefixIcon,
    IconData? suffixIcon,
    bool obscureText = false,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    VoidCallback? onSuffixTap,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
    String? errorText,
  }) {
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
              suffixIcon: suffixIcon != null
                  ? GestureDetector(
                      onTap: onSuffixTap,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Icon(
                          suffixIcon,
                          color: AppColors.authInputHint,
                          size: 22,
                        ),
                      ),
                    )
                  : null,
              suffixIconConstraints: const BoxConstraints(
                minWidth: 46,
                minHeight: 46,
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
        _buildFieldNote(errorText),
      ],
    );
  }

  Widget _buildStepper(int step) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: _buildStepItem(
              stepNumber: 1,
              title: AppStrings.phoneStep,
              currentStep: step,
            ),
          ),
          Flexible(flex: 3, child: _buildStepDivider(step >= 2)),
          Expanded(
            flex: 4,
            child: _buildStepItem(
              stepNumber: 2,
              title: AppStrings.verifyOtp,
              currentStep: step,
            ),
          ),
          Flexible(flex: 3, child: _buildStepDivider(step >= 3)),
          Expanded(
            flex: 4,
            child: _buildStepItem(
              stepNumber: 3,
              title: AppStrings.newPasswordStep,
              currentStep: step,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required int stepNumber,
    required String title,
    required int currentStep,
  }) {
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
              ? const Icon(
                  Icons.check,
                  size: 18,
                  color: AppColors.whiteTextColor,
                )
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
            color: isReached
                ? AppColors.orangeText
                : AppColors.authStepMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildStepDivider(bool isActive) {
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

  Widget _buildOtpBox(int index, ForgotPasswordNotifier notifier) {
    return SizedBox(
      width: 46,
      height: 55,
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _otpFocusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        autofillHints: const [AutofillHints.oneTimeCode],
        maxLength: 6,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
        style: AppTheme.authOtpDigit(color: AppColors.blackTextColor),
        onChanged: (value) {
          if (value.length > 1) {
            notifier.fillOtp(value);
            FocusScope.of(context).unfocus();
            return;
          }

          if (value.isNotEmpty) {
            if (index < 5) {
              _otpFocusNodes[index + 1].requestFocus();
            }
          } else if (index > 0) {
            _otpFocusNodes[index - 1].requestFocus();
          }
          notifier.updateOtpDigit(index, value);
        },
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.whiteTextColor,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.authInputBorder,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.orangeText,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequirement(String text, {required bool isMet}) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isMet ? AppColors.orangeText : AppColors.transparent,
            border: Border.all(
              color: isMet
                  ? AppColors.orangeText
                  : AppColors.authNeutralBorder,
              width: 1,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: AppTheme.authCaption(
            color: isMet ? AppColors.orangeText : AppColors.authTextMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildNextButton(
    ForgotPasswordState state,
    ForgotPasswordNotifier notifier,
  ) {
    final buttonLabel = state.step == 3
        ? AppStrings.resetPassword
        : AppStrings.next;

    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: notifier.canProceed(state.step)
            ? _gradient
            : AppColors.disabledButtonGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ElevatedButton(
        onPressed: notifier.handleNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.transparent,
          shadowColor: AppColors.transparent,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          buttonLabel,
          style: AppTheme.authButton(),
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: GestureDetector(
        onTap: () => context.go(RouteNames.login),
        child: RichText(
          text: TextSpan(
            text: AppStrings.rememberPassword,
            style: AppTheme.authBody(),
            children: [
              TextSpan(
                text: AppStrings.login,
                style: AppTheme.authBody(
                  weight: FontWeight.w600,
                  color: AppColors.orangeText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
