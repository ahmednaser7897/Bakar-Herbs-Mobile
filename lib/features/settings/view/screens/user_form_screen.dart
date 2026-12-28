import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/settings/data/repository/settings_repository.dart';

class UserFormScreen extends StatefulWidget {
  const UserFormScreen({super.key});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Add a user'.tr(),
      onSave: () => getIt<SettingsRepository>().addUser(
        UserRequest(
          name: _nameController.text.trim(),
          phone: FormatHelper.englishDigits(_phoneController.text.trim()),
          password: _passwordController.text,
        ),
      ),

      children: [
        CustomTextField(
          controller: _nameController,
          hint: 'Name'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _phoneController,
          hint: 'Mobile number'.tr(),
          type: TextInputType.phone,
          validator: Validations.phoneValidation,
        ),
        CustomTextField(
          controller: _passwordController,
          hint: 'Password'.tr(),
          type: TextInputType.visiblePassword,
          validator: Validations.newPasswordValidation,
        ),
      ],
    );
  }
}
