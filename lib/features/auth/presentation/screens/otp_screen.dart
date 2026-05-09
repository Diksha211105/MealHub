import 'package:flutter/material.dart';
import 'package:mealhub/core/constants/app_strings.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          AppStrings.otpScreenPending,
        ),
      ),
    );
  }
}
