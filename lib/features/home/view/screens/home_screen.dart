import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_assets.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/features/componnents/app_asset_image.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/user_avatar.dart';
import 'package:bakar_herbs/features/home/view/widgets/sales_bars.dart';
import 'package:bakar_herbs/features/reports/data/models/report_model.dart';
import 'package:bakar_herbs/features/reports/data/repository/reports_repository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadView<HomeModel>(
      request: getIt<ReportsRepository>().getHome,
      padding: const EdgeInsets.fromLTRB(15, 12, 15, 90),
      builder: (context, home, reload) {
        Future<void> open(String route, [Object? arguments]) async {
          await Navigator.pushNamed(context, route, arguments: arguments);
          reload();
        }

        final month = home.monthSummary;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(home, () => open(Routes.profile)),
            AppSizedBox.h2,
            _todayCard(home, () => open(Routes.dailySaleForm)),
            _alerts(home, open),
            SectionTitle(
              title: 'This month'.tr(),
              action: 'All reports'.tr(),
              onAction: () => open(Routes.reports),
            ),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Sales'.tr(),
                    value: month?.sales,
                    icon: Icons.point_of_sale_rounded,
                    onTap: () => open(Routes.dailySales),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatTile(
                    label: 'Estimated profit'.tr(),
                    value: month?.profit,
                    icon: Icons.savings_rounded,
                    color: (month?.profit ?? 0) < 0
                        ? AppColors.error
                        : AppColors.green,
                    onTap: () => open(Routes.reports),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Purchases'.tr(),
                    value: (month?.purchases ?? 0) - (month?.returns ?? 0),
                    icon: Icons.local_shipping_rounded,
                    color: AppColors.burgundy,
                    onTap: () => open(Routes.purchaseInvoices),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatTile(
                    label: 'Expenses'.tr(),
                    value: month?.expenses,
                    icon: Icons.payments_rounded,
                    color: AppColors.orange,
                    onTap: () => open(Routes.expenses),
                  ),
                ),
              ],
            ),
            SectionTitle(title: 'Sales of the last days'.tr()),
            AppCard(child: SalesBars(days: home.lastDays ?? [])),
          ],
        );
      },
    );
  }

  Widget _header(HomeModel home, VoidCallback onUser) {
    final user = getIt<AppPreferences>().loadUserData;
    return Row(
      children: [
        AppAssetImage(
          uri: AppAssets.appLogo,
          width: 13.w,
          height: 13.w,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(home.shopName ?? '', style: AppTextStyle.smallHeadline),
              Text(
                '${'Hello'.tr()} ${user?.name ?? ''} • ${FormatHelper.date(home.today)}',
                style: AppTextStyle.body,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onUser,
          child: UserAvatar(imageUrl: user?.imageUrl, name: user?.name),
        ),
      ],
    );
  }

  Widget _todayCard(HomeModel home, VoidCallback onTap) {
    final today = home.todaySummary;
    final light = AppTextStyle.body.copyWith(
      color: AppColors.white.withValues(alpha: .85),
    );
    Widget method(String title, double? value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: light),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              FormatHelper.number(value),
              style: AppTextStyle.title.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text("Today's sales".tr(), style: light)),
                Icon(
                  home.todaySalesRecorded == true
                      ? Icons.edit_rounded
                      : Icons.add_circle_rounded,
                  color: AppColors.white,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (home.todaySalesRecorded == true) ...[
              Text(
                FormatHelper.money(today?.sales),
                style: AppTextStyle.headline.copyWith(
                  color: AppColors.white,
                  fontSize: 24.sp,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  method('Cash'.tr(), today?.salesCash),
                  method('Wallet'.tr(), today?.salesWallet),
                  method('Instapay'.tr(), today?.salesInstapay),
                ],
              ),
            ] else
              Text(
                "Tap to write today's sales".tr(),
                style: AppTextStyle.smallHeadline.copyWith(
                  color: AppColors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _alerts(
    HomeModel home,
    Future<void> Function(String route, [Object? arguments]) open,
  ) {
    final alerts = [
      if ((home.priceReviews ?? 0) > 0)
        (
          Icons.price_change_rounded,
          AppColors.error,
          'Products whose cost went up'.tr(),
          '${home.priceReviews}',
          () => open(Routes.products, {'priceReviewNeeded': true}),
        ),
      if ((home.expiringItems ?? 0) > 0)
        (
          Icons.event_busy_rounded,
          AppColors.orange,
          'Products that expire soon'.tr(),
          '${home.expiringItems}',
          () => open(Routes.expiring),
        ),
      if ((home.openShortages ?? 0) > 0)
        (
          Icons.playlist_add_check_rounded,
          AppColors.blue,
          'Shortages to buy'.tr(),
          '${home.openShortages}',
          () => open(Routes.shortages),
        ),
      if ((home.suppliersRemaining ?? 0) > 0)
        (
          Icons.handshake_rounded,
          AppColors.burgundy,
          'What you owe the suppliers'.tr(),
          FormatHelper.money(home.suppliersRemaining),
          () => open(Routes.suppliers),
        ),
      if ((home.runningOffers ?? 0) > 0)
        (
          Icons.local_offer_rounded,
          AppColors.green,
          'Running offers'.tr(),
          '${home.runningOffers}',
          () => open(Routes.offers),
        ),
    ];
    if (alerts.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: 'Needs your attention'.tr()),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (icon, color, title, value, onTap) in alerts)
                InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    child: Row(
                      children: [
                        Icon(icon, color: color, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            title,
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.textMain,
                            ),
                          ),
                        ),
                        Text(
                          value,
                          style: AppTextStyle.subTitle.copyWith(
                            color: color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
