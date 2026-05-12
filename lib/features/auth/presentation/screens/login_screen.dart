import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mealhub/core/constants/app_colors.dart';
import 'package:mealhub/features/auth/presentation/providers/auth_provider.dart';
import 'package:mealhub/features/auth/presentation/widgets/login_card.dart';
import 'package:mealhub/routes/route_names.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authProvider);
    final notifier = ref.read(authProvider.notifier);

    _syncTextController(usernameController, state.username);
    _syncTextController(passwordController, state.password);

    ref.listen<AuthState>(authProvider, (previous, next) {
      if (next.isSuccess && previous?.isSuccess != true) {
        context.go(RouteNames.home);
        notifier.reset();
      }

      if (next.error != null && previous?.error != next.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final topSpacing = (constraints.maxHeight * 0.24).clamp(
                150.0,
                220.0,
              );

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      SizedBox(height: topSpacing),
                      LoginCard(
                        usernameController: usernameController,
                        passwordController: passwordController,
                        onUsernameChanged: notifier.updateUsername,
                        onPasswordChanged: notifier.updatePassword,
                        isPasswordVisible: state.isPasswordVisible,
                        onTogglePassword: notifier.togglePasswordVisibility,
                        onLogin: () {
                          notifier.login();
                        },
                        isLoading: state.isLoading,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
