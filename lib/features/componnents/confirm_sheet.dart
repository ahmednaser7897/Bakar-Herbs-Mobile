import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';

// Asks before a step that can't be undone. True means yes.
Future<bool> showConfirmSheet({
  required BuildContext context,
  required String title,
  String? message,
  required String confirmText,
  Color color = AppColors.error,
}) async {
  final result = await showAppBottomSheet(
    context: context,
    title: title,
    body: Builder(
      builder: (context) => Column(
        children: [
          if (message != null)
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyle.body,
            ),
          AppSizedBox.h3,
          CustomButton(
            text: confirmText,
            butcolor: color,
            onTap: () => Navigator.pop(context, true),
          ),
          AppSizedBox.h1,
          CustomButton(
            text: 'Cancel'.tr(),
            butcolor: AppColors.backGround3,
            txtcolor: AppColors.textMain,
            onTap: () => Navigator.pop(context, false),
          ),
        ],
      ),
    ),
  );
  return result == true;
}
