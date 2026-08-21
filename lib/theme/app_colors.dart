import 'package:flutter/material.dart';

/// Venting brand tokens (aligned with mobile splash palette).
abstract final class AppColors {
  static const Color primary = Color(0xFFC45CFF);
  static const Color primaryDark = Color(0xFF8B2FDB);
  static const Color primaryLight = Color(0xFFE0A6FF);
  static const Color primarySoft = Color(0xFFF5EBFF);
  static const Color glow = Color(0xFFB44DFF);

  static const Color error = Color(0xFFDF1C41);
  static const Color success = Color(0xFF22C55E);

  static const Color background = Color(0xFFF7F5FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE4DCEF);
  static const Color textPrimary = Color(0xFF1A1228);
  static const Color textSecondary = Color(0xFF6B6280);

  static const Color sidebar = Color(0xFF0A0614);
  static const Color sidebarActive = Color(0xFFC45CFF);

  /// Login brand panel gradient (dark purple like mobile splash).
  static const Color loginGradientStart = Color(0xFF0A0614);
  static const Color loginGradientMid = Color(0xFF12081F);
  static const Color loginGradientEnd = Color(0xFF2A1248);

  static const List<Color> loginBackgroundGradient = [
    loginGradientStart,
    loginGradientMid,
    loginGradientEnd,
  ];

  static const List<Color> brandGradient = [primaryLight, primary, primaryDark];
}
