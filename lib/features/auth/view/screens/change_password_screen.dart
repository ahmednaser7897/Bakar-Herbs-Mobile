import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Change password'.tr(),
      onSave: () => getIt<AuthRepository>().changePassword({
        'currentPassword': _currentController.text,
        'newPassword': _passwordController.text,
      }),
      onSuccess: (response) async {
        // The old tokens stopped, the answer has new ones
        await getIt<AppPreferences>().login(response.data);
        if (context.mounted) Navigator.pop(context);
      },
      children: [
        CustomTextField(
          controller: _currentController,
          hint: 'Current password'.tr(),
          type: TextInputType.visiblePassword,
          validator: Validations.normalValidation,
        ),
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
