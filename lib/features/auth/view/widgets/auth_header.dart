import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_assets.dart';
import 'package:bakar_herbs/core/extensions.dart';

class AuthHeader extends StatelessWidget {
  final String? title;
  final String subtitle;
  const AuthHeader({super.key, this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppSizedBox.h2,
        Image.asset(AppAssets.logoName, height: 17.h, fit: BoxFit.contain),
        AppSizedBox.h3,
        if (title != null) ...[
          Text(title!, style: AppTextStyle.headline),
          AppSizedBox.h1,
        ],
        Text(subtitle, style: AppTextStyle.body, textAlign: TextAlign.center),
        AppSizedBox.h4,
      ],
    );
  }
}
