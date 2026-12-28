// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

class Constants {
  static const String empty = "";
  static const int zero = 0;
  static const double zeroDouble = 0.0;
  static const int apiTimeOut = 90000;
  static const String defaultLanguage = 'ar';
  static const String defaultCurrency = 'ج.م';
  static const String arLanguage = 'ar';
  static const String enLanguage = 'en';
  static const String hijriDate = 'hijriDate';
  static const String gregorianDate = 'gregorianDate';
  static const String arFont = 'IBMPlexSansArabic';
  static const String enFont = 'Poppins';
  static const int splashDelay = 2;
  static const int sliderAnimationTime = 300;

  static const passwordLengthGlobal = 8;

  static const double defaultRadius = 10.0;
  static const double defaultSmallRadius = 5.0;
  static const double defaultSearshRadius = 20;

  static const double defaultPadding = 10;
  static const double defaultSmallPadding = 5.0;

  static const double textPrimarySizeGlobal = 18.00;
  static const double textBoldSizeGlobal = 15.00;
  static const double textNormalSizeGlobal = 18.00;
  static const double textSecondarySizeGlobal = 16.00;
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];
  static const String translationsPath = "assets/translations";

  static const int pageSize = 20;
}
