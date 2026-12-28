import 'package:bakar_herbs/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/di/di.dart';

import '../data/storage/local/app_prefs.dart';
import 'app_colors.dart';
import 'text_style.dart';

ThemeData lightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backGround,
    fontFamily: getIt<AppPreferences>().font,
    fontFamilyFallback: const [Constants.arFont, Constants.enFont],
    primaryColor: AppColors.primary,
    primaryColorLight: AppColors.primaryLight,
    primaryColorDark: AppColors.primaryDark,
    disabledColor: AppColors.darkGrey,
    //splashColor: AppColors.primaryLight,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    splashFactory: NoSplash.splashFactory, // 🔥 stops ripple
    // ripple effect color
    // cardview theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.backGround2,
      elevation: 0,
      selectedIconTheme: IconThemeData(color: AppColors.primary),
    ),
    cardTheme: const CardThemeData(
      color: AppColors.backGround2,
      shadowColor: AppColors.grey,
      elevation: 4,
      clipBehavior: Clip.hardEdge,
    ),
    // app bar theme
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.backGround2,
      shadowColor: AppColors.black,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: AppTextStyle.subTitle.copyWith(
        color: AppColors.textMain,
        fontFamily: getIt<AppPreferences>().font,
      ),
    ),
    // button theme
    buttonTheme: const ButtonThemeData(
      shape: StadiumBorder(),
      disabledColor: AppColors.darkGrey,
      buttonColor: AppColors.primary,
      splashColor: AppColors.primaryLight,
    ),

    // elevated button them
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: AppTextStyle.title.copyWith(
          color: AppColors.textMain,
          fontFamily: getIt<AppPreferences>().font,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    // input decoration theme (text form field)
    inputDecorationTheme: InputDecorationTheme(
      // content padding
      contentPadding: const EdgeInsets.all(8),
      // hint style
      hintStyle: AppTextStyle.title,
      labelStyle: AppTextStyle.subTitle,

      // enabled border style
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),

      // focused border style
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),

      // error border style
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.error),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      // focused border style
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
    // label style
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.backGround2,
      error: AppColors.error,
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(AppColors.primary),
    ),
  );
}

ThemeData darkTheme() => ThemeData();
