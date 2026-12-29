import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';
import 'package:bakar_herbs/features/auth/view/widgets/user_info_fields.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final UserInfoForm _form = UserInfoForm(widget.user);

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Edit my account'.tr(),
      onSave: () => getIt<AuthRepository>().updateMe(_form.toRequest()),
      onSuccess: (_) async {
        // The saved copy shows the new name and picture on the other screens
        final result = await getIt<AuthRepository>().getMe();
        final user = result.fold((l) => null, (r) => r.data);
        if (user != null) await getIt<AppPreferences>().userData(user);
        if (context.mounted) Navigator.pop(context, true);
      },
      children: [UserInfoFields(form: _form)],
    );
  }
}
