import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';
import 'package:bakar_herbs/features/auth/view/widgets/auth_header.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String get _phone => FormatHelper.englishDigits(_phoneController.text.trim());

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Forgot your password?'.tr()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AuthHeader(
                subtitle: 'Write your mobile number and we will send you a code'
                    .tr(),
              ),
              CustomTextField(
                controller: _phoneController,
                hint: 'Mobile number'.tr(),
                type: TextInputType.phone,
                prefix: const Icon(
                  Icons.phone_outlined,
                  color: AppColors.primary,
                ),
                validator: Validations.phoneValidation,
              ),
              AppSizedBox.h3,
              AppSaveButton(
                text: 'Send the code'.tr(),
                onSave: () => _formKey.currentState!.validate()
                    ? getIt<AuthRepository>().forgotPassword({'phone': _phone})
                    : null,
                onSuccess: (_) => Navigator.pushNamed(
                  context,
                  Routes.otpVerificationScreen,
                  arguments: _phone,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
