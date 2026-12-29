import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/settings/view/widgets/user_info_view.dart';

class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My account'.tr()),
      body: AppLoadView<UserModel>(
        request: getIt<AuthRepository>().getMe,
        builder: (context, user, reload) => Column(
          children: [
            UserInfoView(user: user),
            AppCard(
              onTap: () => Navigator.pushNamed(context, Routes.addresses),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'My addresses'.tr(),
                      style: AppTextStyle.subTitle,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: AppColors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            CustomButton(
              text: 'Edit my account'.tr(),
              onTap: () async {
                final saved = await Navigator.pushNamed(
                  context,
                  Routes.profileForm,
                  arguments: {'user': user},
                );
                if (saved == true) reload();
              },
            ),
          ],
        ),
      ),
    );
  }
}
