import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/componnents/user_avatar.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/settings/data/repository/settings_repository.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = getIt<SettingsRepository>();
    final myId = getIt<AppPreferences>().loadUserData?.id;
    return Scaffold(
      appBar: CustomAppBar(title: 'Who uses the app'.tr()),
      body: AppLoadView<List<UserModel>>(
        request: repository.getUsers,
        builder: (context, users, reload) => Column(
          children: [
            AddRow(
              text: 'Add a user'.tr(),
              onTap: () async {
                final saved = await Navigator.pushNamed(
                  context,
                  Routes.userForm,
                );
                if (saved == true) reload();
              },
            ),
            for (final user in users)
              AppCard(
                onTap: () => Navigator.pushNamed(
                  context,
                  Routes.userDetails,
                  arguments: {'user': user},
                ),
                child: Row(
                  children: [
                    UserAvatar(imageUrl: user.imageUrl, name: user.name),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.name ?? '', style: AppTextStyle.subTitle),
                          Text(
                            user.phoneNumber ?? '',
                            style: AppTextStyle.subBody,
                          ),
                          Text(
                            '${'Last login'.tr()}: ${FormatHelper.dateTime(user.lastLoginAt)}',
                            style: AppTextStyle.subBody,
                          ),
                        ],
                      ),
                    ),
                    if (user.id == myId)
                      StatusChip(text: 'You'.tr())
                    else
                      Switch(
                        value: user.isActive ?? false,
                        onChanged: (value) async {
                          final result = await repository.setUserActive(
                            user.id!,
                            value,
                          );
                          result.fold(
                            (l) => CustomToast.show(
                              message: l.message,
                              type: ToastType.error,
                            ),
                            (r) => CustomToast.show(message: r.message ?? ''),
                          );
                          reload();
                        },
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
