import 'dart:io';

import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/core/utils/functions/function_utils.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/features/componnents/app_asset_image.dart';

import '../../app_assets.dart';

class ErrorWidgetCachedNetworkImage extends StatelessWidget {
  const ErrorWidgetCachedNetworkImage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppAssetImage(
      height: 60.w,
      width: 60.w,
      uri: isEnglish(Platform.localeName)
          ? AppAssets.appLogo
          : AppAssets.appLogoAr,
      fit: BoxFit.contain,
    );
  }
}
