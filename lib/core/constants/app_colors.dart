import 'package:flutter/material.dart';

class AppColors {
  static const gradientStart = Color(0xFFF66E14);
  static const gradientEnd = Color(0xFFE66B1A);
  static const cardColor = Color(0xFFFBFAF9);
  static const borderColor = Color(0xFF9E9E9E);
  static const greyText = Color(0xFF999999);
  static const orangeText = Color(0xFFF97415);
  static const whiteTextColor = Color(0xFFFFFFFF);
  static const blackTextColor = Color(0xFF000000);
  static const transparent = Color(0x00000000);
  static const overlayWhite20 = Color(0x33FFFFFF);
  static const authTextPrimary = Color(0xFF111111);
  static const authTextSecondary = Color(0xFF4A4A4A);
  static const authTextMuted = Color(0xFFA2A2A2);
  static const authNeutralBorder = Color(0xFF949494);

  static const authInputHint = Color(0xFF9E9E9E);
  static const authInputBorder = Color(0xFFE0E0E0);
  static const authError = Color(0xFFD64545);
  static const authStepInactive = Color(0xFFF3F0ED);
  static const authStepLineInactive = Color(0xFFEDE9E6);
  static const authStepMuted = Color(0xFF7E6F67);
  static const authDisabledStart = Color(0xFFD9D9D9);
  static const authDisabledEnd = Color(0xFFC8C8C8);
  static const authSuccessToastStart = Color(0xFF20262E);
  static const authSuccessToastEnd = Color(0xFF111418);
  static const authSuccessToastSubtitle = Color(0xFFE1E5EA);
  static const authShadow = Color(0x33000000);
  static const authBannerErrorBackground = Color(0xFFFFF1F1);
  static const authBannerSuccessBackground = Color(0xFFF8F3ED);
  static const authBannerSuccessBorder = Color(0xFFF3C59D);
  static const authBannerSuccessText = Color(0xFF8A4B14);

  static const primaryGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.32, 0.87],
  );

  static const primaryTopDownGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradientStart, gradientEnd],
  );

  static const disabledButtonGradient = LinearGradient(
    colors: [authDisabledStart, authDisabledEnd],
  );

  static const successToastGradient = LinearGradient(
    colors: [authSuccessToastStart, authSuccessToastEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const primaryDiagonalGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
