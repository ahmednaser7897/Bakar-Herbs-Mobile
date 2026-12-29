import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/auth/view/widgets/user_info_fields.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/settings/data/repository/settings_repository.dart';

class UserFormScreen extends StatefulWidget {
  const UserFormScreen({super.key});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _form = UserInfoForm();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _form.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Add a user'.tr(),
      onSave: () => getIt<SettingsRepository>().addUser(
        _form.toRequest(password: _passwordController.text),
      ),
      children: [
        UserInfoFields(
          form: _form,
          afterPhone: CustomTextField(
            controller: _passwordController,
            hint: 'Password'.tr(),
            type: TextInputType.visiblePassword,
            validator: Validations.newPasswordValidation,
          ),
        ),
      ],
    );
  }
}
