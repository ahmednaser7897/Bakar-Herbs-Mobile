import 'package:flutter/material.dart';

// The palette comes from the logo: the green robe, the copper pestle,
// the burgundy sign and the paper behind them.
class AppColors {
  static const Color backGround = Color(0xFFFAF6EF);
  static const Color backGround2 = Color(0xFFFFFFFF);
  static const Color backGround3 = Color(0xFFF3EADB);

  static const Color textMain = Color(0xFF26261F);
  static const Color textSub = Color(0xFF6F675B);

  static const Color primary = Color(0xFF2F5241);
  static const Color primaryLight = Color(0xFF47735D);
  static const Color primaryDark = Color(0xFF1F3A2E);
  static const Color secondary = Color(0xFFB4683F);
  static const Color burgundy = Color(0xFF5B2026);
  static const Color gold = Color(0xFFB98A2F);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryLight, primaryDark],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
  );

  static const Color borderColor = Color(0xFFEBE2D3);
  static const Color cardBorder = borderColor;
  static Color shadowColor = const Color(0xFF5B4A2E).withValues(alpha: .07);
  static Color iconBorderColor = Colors.black.withValues(alpha: 0.08);

  static const Color darkGrey = Color(0xff6E6A7C);
  static const Color lightgrey = Color(0xffa5a5a5);
  static const Color grey = Color(0xff8A8378);
  static const Color black = Color(0xff000000);
  static const Color white = Color(0xffFFFFFF);
  static const Color hintText = Color(0xffA79F92);
  static const Color unSelectedNav = Color(0xff9A9184);
  static Color shimmerGradientColorStart = const Color(0xFFEFE7DA);
  static Color shimmerGradientColorEnd = const Color(0xFFF9F4EB);

  static const Color green = Color(0xff2E7D4F);
  static const Color red = Color(0xffB3322E);
  static const Color orange = Color(0xffC2701C);
  static const Color blue = Color(0xff2F6690);
  static const Color yellow = Color(0xffE0B24A);
  static const Color error = red;
  static const Color transparent = Colors.transparent;
}
