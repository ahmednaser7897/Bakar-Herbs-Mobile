import 'dart:ui' as ui;

import 'package:pinput/pinput.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';
import 'package:bakar_herbs/features/auth/view/widgets/auth_header.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phone;
  const OtpVerificationScreen({super.key, required this.phone});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();

  String get _code => FormatHelper.englishDigits(_otpController.text);

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 12.w,
      height: 14.w,
      textStyle: AppTextStyle.subHeadline,
      decoration: BoxDecoration(
        color: AppColors.backGround2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
    );
    return Scaffold(
      appBar: CustomAppBar(title: 'Verification code'.tr()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            AuthHeader(
              subtitle: '${'Write the code sent to'.tr()} ${widget.phone}',
            ),
            Directionality(
              textDirection: ui.TextDirection.ltr,
              child: Pinput(
                controller: _otpController,
                length: 6,
                autofocus: true,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyDecorationWith(
                  border: Border.all(color: AppColors.primary, width: 1.5),
                ),
              ),
            ),
            AppSizedBox.h4,
            AppSaveButton(
              text: 'Confirm'.tr(),
              showMessage: false,
              onSave: () {
                if (_code.length < 6) {
                  CustomToast.show(
                    message: 'Write the whole code'.tr(),
                    type: ToastType.error,
                  );
                  return null;
                }
                return getIt<AuthRepository>().verifyOtp({
                  'phone': widget.phone,
                  'code': _code,
                });
              },
              onSuccess: (_) => Navigator.pushNamed(
                context,
                Routes.resetPasswordScreen,
                arguments: {'phone': widget.phone, 'code': _code},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
