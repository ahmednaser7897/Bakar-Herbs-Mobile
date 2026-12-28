import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserModel? _user = getIt<AppPreferences>().loadUserData;
  late final _nameController = TextEditingController(text: _user?.name);
  late final _phoneController = TextEditingController(text: _user?.phoneNumber);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'My account'.tr(),
      onSave: () => getIt<AuthRepository>().updateMe(
        UpdateUserRequest(
          name: _nameController.text.trim(),
          phone: FormatHelper.englishDigits(_phoneController.text.trim()),
          imageUrl: _user?.imageUrl,
        ),
      ),
      onSuccess: (_) async {
        // The saved copy shows the new name on the home screen
        final result = await getIt<AuthRepository>().getMe();
        final user = result.fold((l) => null, (r) => r.data);
        if (user != null) await getIt<AppPreferences>().userData(user);
        if (context.mounted) Navigator.pop(context, true);
      },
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
      ],
    );
  }
}
