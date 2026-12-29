import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_cubit/app_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/confirm_sheet.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/user_avatar.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showConfirmSheet(
      context: context,
      title: 'Do you want to log out?'.tr(),
      confirmText: 'Log out'.tr(),
    );
    if (!confirmed) return;
    final prefs = getIt<AppPreferences>();
    // The phone forgets the login even when the server can't be reached
    await getIt<AuthRepository>().logout({'refreshToken': prefs.refreshToken});
    await prefs.logOut();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.loginScreen,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    void open(String route) => Navigator.pushNamed(context, route);
    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 14, 15, 90),
      children: [
        Text('More'.tr(), style: AppTextStyle.subHeadline),
        const SizedBox(height: 12),
        const _MyAccountCard(),
        SectionTitle(title: 'Selling'.tr()),
        _MoreGroup(
          items: [
            (
              Icons.receipt_long_rounded,
              'Customer invoices',
              () => open(Routes.customerInvoices),
            ),
            (
              Icons.point_of_sale_rounded,
              'Daily sales',
              () => open(Routes.dailySales),
            ),
            (Icons.local_offer_rounded, 'Offers', () => open(Routes.offers)),
            (
              Icons.playlist_add_check_rounded,
              'Shortages',
              () => open(Routes.shortages),
            ),
          ],
        ),
        SectionTitle(title: 'Money'.tr()),
        _MoreGroup(
          items: [
            (Icons.bar_chart_rounded, 'Reports', () => open(Routes.reports)),
            (Icons.payments_rounded, 'Expenses', () => open(Routes.expenses)),
            (Icons.groups_rounded, 'Workers', () => open(Routes.workers)),
            (
              Icons.request_quote_rounded,
              "Workers' advances",
              () => open(Routes.advances),
            ),
            (
              Icons.account_balance_wallet_rounded,
              "Owner's withdrawals",
              () => open(Routes.withdrawals),
            ),
          ],
        ),
        SectionTitle(title: 'Lists of the shop'.tr()),
        _MoreGroup(
          items: [
            (
              Icons.category_rounded,
              'Categories',
              () => open(Routes.categories),
            ),
            (Icons.verified_rounded, 'Brands', () => open(Routes.brands)),
            (Icons.scale_rounded, 'Units', () => open(Routes.units)),
            (
              Icons.sell_rounded,
              'Expense types',
              () => open(Routes.expenseTypes),
            ),
            (
              Icons.event_busy_rounded,
              'Products that expire soon',
              () => open(Routes.expiring),
            ),
          ],
        ),
        SectionTitle(title: 'Settings'.tr()),
        _MoreGroup(
          items: [
            (
              Icons.storefront_rounded,
              'Shop details',
              () => open(Routes.shopSetting),
            ),
            (
              Icons.manage_accounts_rounded,
              'Who uses the app',
              () => open(Routes.users),
            ),
            (
              Icons.lock_rounded,
              'Change password',
              () => open(Routes.changePasswordScreen),
            ),
            (
              Icons.language_rounded,
              // Written in the language that it changes to
              isArabic ? 'English' : 'العربية',
              () => AppCubit.get(context).changeLang(isArabic ? 'en' : 'ar'),
            ),
            (Icons.logout_rounded, 'Log out', () => _logout(context)),
          ],
        ),
      ],
    );
  }
}

// Who is logged in. It reads the saved copy again after an edit
class _MyAccountCard extends StatefulWidget {
  const _MyAccountCard();

  @override
  State<_MyAccountCard> createState() => _MyAccountCardState();
}

class _MyAccountCardState extends State<_MyAccountCard> {
  @override
  Widget build(BuildContext context) {
    final user = getIt<AppPreferences>().loadUserData;
    return AppCard(
      onTap: () async {
        await Navigator.pushNamed(context, Routes.profile);
        if (mounted) setState(() {});
      },
      child: Row(
        children: [
          UserAvatar(imageUrl: user?.imageUrl, name: user?.name, size: 54),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user?.name ?? '', style: AppTextStyle.title),
                Text('My account'.tr(), style: AppTextStyle.body),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: AppColors.grey,
          ),
        ],
      ),
    );
  }
}

class _MoreGroup extends StatelessWidget {
  final List<(IconData, String, VoidCallback)> items;
  const _MoreGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (index, (icon, title, onTap)) in items.indexed) ...[
            if (index > 0)
              const Divider(
                height: 1,
                indent: 52,
                color: AppColors.borderColor,
              ),
            ListTile(
              dense: true,
              leading: Icon(icon, color: AppColors.primary),
              title: Text(title.tr(), style: AppTextStyle.subTitle),
              trailing: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.grey,
              ),
              onTap: onTap,
            ),
          ],
        ],
      ),
    );
  }
}
