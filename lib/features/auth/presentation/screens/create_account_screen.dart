import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mealhub/features/auth/presentation/providers/auth_provider.dart'; 
import '../widgets/register_footer.dart';
import '../widgets/register_header.dart';
import '../widgets/register_primary_button.dart';
import '../widgets/register_step1.dart';
import '../widgets/register_step2.dart';
import '../widgets/register_step3.dart';
import '../widgets/register_stepper.dart';
import '../widgets/register_status_banner.dart';

class CreateAccountScreen extends ConsumerStatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  static final DateFormat _dobFormat = DateFormat('dd-MM-yyyy');
  static const _gradient = LinearGradient(
    colors: [Color(0xFFF66E14), Color(0xFFE66B1A)],
    stops: [0.32, 0.87],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  static const _borderRadiusTop = BorderRadius.only(
    topLeft: Radius.circular(40),
    topRight: Radius.circular(40),
  );

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _dobController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  late final List<TextEditingController> _otpControllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _otpControllers = List.generate(6, (_) => TextEditingController());
    _focusNodes = List.generate(6, (_) => FocusNode());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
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
    ref.read(registerProvider.notifier).updateDob(formattedDob);
  }

  Future<void> _showSuccessToast() async {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          duration: const Duration(milliseconds: 1400),
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          content: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF20262E), Color(0xFF111418)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33000000),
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
                    gradient: LinearGradient(
                      colors: [Color(0xFFF66E14), Color(0xFFE66B1A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Account created',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'You are ready to log in now.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFE1E5EA),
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

  void _handleBackPressed(int step, RegisterNotifier notifier) {
    if (step > 1) {
      notifier.prevStep();
      return;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registerProvider);
    final notifier = ref.read(registerProvider.notifier);
    final step = state.step;
    final canProceed = notifier.canProceed(step);

    _syncTextController(_nameController, state.fullName);
    _syncTextController(_phoneController, state.phone);
    _syncTextController(_emailController, state.email);
    _syncTextController(_dobController, state.dob);
    _syncTextController(_usernameController, state.username);
    _syncTextController(_passwordController, state.password);
    for (var i = 0; i < _otpControllers.length; i++) {
      _syncTextController(_otpControllers[i], state.otpDigits[i]);
    }

    ref.listen<RegisterState>(registerProvider, (previous, next) {
      if (next.error != null && previous?.error != next.error && mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(next.error!)));
      }

      if (next.successMessage != null &&
          previous?.successMessage != next.successMessage &&
          !next.isSuccess &&
          mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(next.successMessage!)));
      }

      if (next.isSuccess && previous?.isSuccess != true && mounted) {
        _showSuccessToast().then((_) {
          if (mounted) {
            notifier.reset();
            context.go('/login');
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
              child: RegisterHeader(
                title: 'Create Account',
                onBackTap: () => _handleBackPressed(step, notifier),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFFBFAF9),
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
                        RegisterStepper(currentStep: step),
                        const SizedBox(height: 32),
                        if (step == 1)
                          RegisterStep1(
                            nameController: _nameController,
                            phoneController: _phoneController,
                            emailController: _emailController,
                            dobController: _dobController,
                            nameError: state.showStep1Errors
                                ? notifier.validateName()
                                : null,
                            phoneError: state.showStep1Errors
                                ? notifier.validatePhone()
                                : null,
                            emailError: state.showStep1Errors
                                ? notifier.validateEmail()
                                : null,
                            dobError: state.showStep1Errors
                                ? notifier.validateDob()
                                : null,
                            onNameChanged: notifier.updateFullName,
                            onPhoneChanged: notifier.updatePhone,
                            onEmailChanged: notifier.updateEmail,
                            onPickDob: _pickDob,
                          ),
                        if (step == 2)
                          RegisterStep2(
                            usernameController: _usernameController,
                            passwordController: _passwordController,
                            passwordValue: state.password,
                            isPasswordVisible: state.isPasswordVisible,
                            usernameError: state.showStep2Errors
                                ? notifier.validateUsername()
                                : null,
                            passwordError: state.showStep2Errors
                                ? notifier.validatePassword()
                                : null,
                            onUsernameChanged: notifier.updateUsername,
                            onPasswordChanged: notifier.updatePassword,
                            onTogglePasswordVisibility:
                                notifier.togglePasswordVisibility,
                          ),
                        if (step == 3)
                          RegisterStep3(
                            otpControllers: _otpControllers,
                            focusNodes: _focusNodes,
                            otpSecondsRemaining: state.otpSecondsRemaining,
                            otpError: state.showStep3Errors
                                ? notifier.validateOtp()
                                : null,
                            onOtpChanged: notifier.updateOtpDigit,
                            onOtpAutoFill: (value) {
                              notifier.fillOtp(value);
                              FocusScope.of(context).unfocus();
                            },
                            onResendOtp: () {
                              notifier.resendOtp();
                            },
                          ),
                        if (state.error != null) ...[
                          const SizedBox(height: 20),
                          RegisterStatusBanner(
                            message: state.error!,
                            isError: true,
                          ),
                        ],
                        const SizedBox(height: 48),
                        RegisterPrimaryButton(
                          text: step == 3 ? 'Create Account' : 'Next',
                          isEnabled: canProceed,
                          isLoading: state.isLoading,
                          enabledGradient: _gradient,
                          onPressed: () {
                            notifier.handleNext();
                          },
                        ),
                        const SizedBox(height: 24),
                        RegisterFooter(onLoginTap: () => Navigator.pop(context)),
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
}
