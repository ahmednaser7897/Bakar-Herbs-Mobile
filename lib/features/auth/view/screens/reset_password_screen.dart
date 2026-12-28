import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';

// The last step of "forgot password"
class ResetPasswordScreen extends StatefulWidget {
  final String phone;
  final String code;
  const ResetPasswordScreen({
    super.key,
    required this.phone,
    required this.code,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'New password'.tr(),
      onSave: () => getIt<AuthRepository>().resetPassword({
        'phone': widget.phone,
        'code': widget.code,
        'newPassword': _passwordController.text,
      }),
      onSuccess: (_) => Navigator.pushNamedAndRemoveUntil(
        context,
        Routes.loginScreen,
        (route) => false,
      ),
      children: [
        CustomTextField(
          controller: _passwordController,
          hint: 'New password'.tr(),
          type: TextInputType.visiblePassword,
          validator: Validations.newPasswordValidation,
        ),
        CustomTextField(
          controller: _confirmController,
          hint: 'Write it again'.tr(),
          type: TextInputType.visiblePassword,
          validator: (value) => value == _passwordController.text
              ? null
              : 'The two passwords are different'.tr(),
        ),
      ],
    );
  }
}
