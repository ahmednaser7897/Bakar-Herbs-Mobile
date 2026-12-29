import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/auth/data/enums/gender.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/user_avatar.dart';

// All the details of a user, for reading
class UserInfoView extends StatelessWidget {
  final UserModel user;
  const UserInfoView({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isActive = user.isActive ?? true;
    String text(String? value) => (value ?? '').isEmpty ? '-' : value!;
    return Column(
      children: [
        UserAvatar(
          imageUrl: user.imageUrl,
          name: user.name,
          size: 104,
          showBigImageOnTap: true,
        ),
        const SizedBox(height: 10),
        Text(user.name ?? '', style: AppTextStyle.smallHeadline),
        if ((user.bio ?? '').isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              user.bio!,
              textAlign: TextAlign.center,
              style: AppTextStyle.body,
            ),
          ),
        const SizedBox(height: 8),
        StatusChip(
          text: (isActive ? 'Active' : 'Stopped').tr(),
          color: isActive ? AppColors.green : AppColors.error,
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            children: [
              InfoLine(
                label: 'Mobile number'.tr(),
                value: text(user.phoneNumber),
              ),
              InfoLine(label: 'Email'.tr(), value: text(user.email)),
              InfoLine(label: 'Gender'.tr(), value: text(user.gender?.title)),
              InfoLine(
                label: 'Birth date'.tr(),
                value: FormatHelper.date(user.birthDate),
              ),
              InfoLine(
                label: 'Age'.tr(),
                value: user.age == null ? '-' : '${user.age} ${'years'.tr()}',
              ),
              InfoLine(
                label: 'Last login'.tr(),
                value: FormatHelper.dateTime(user.lastLoginAt),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
