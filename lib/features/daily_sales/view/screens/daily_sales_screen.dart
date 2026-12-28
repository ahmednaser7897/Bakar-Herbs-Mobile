import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/daily_sales/controller/daily_sales_cubit.dart';
import 'package:bakar_herbs/features/daily_sales/data/models/daily_sale_model.dart';

class DailySalesScreen extends StatelessWidget {
  const DailySalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<DailySalesCubit, DailySaleModel>(
      title: 'Daily sales'.tr(),
      create: () =>
          getIt<DailySalesCubit>()
            ..filters.addAll(MonthBar.query(DateTime.now())),
      hasSearch: false,
      addText: "Day's sales".tr(),
      emptyTitle: 'No sales written in this month'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.dailySaleForm),
      header: (cubit) =>
          MonthBar(month: cubit.month, onChanged: cubit.setMonth),
      itemBuilder: (context, sale, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.dailySaleForm,
            arguments: sale.saleDate,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLine(
              label: FormatHelper.date(sale.saleDate),
              value: FormatHelper.money(sale.total),
              isBold: true,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                StatusChip(
                  text:
                      '${'Cash'.tr()} ${FormatHelper.number(sale.cashAmount)}',
                ),
                StatusChip(
                  text:
                      '${'Wallet'.tr()} ${FormatHelper.number(sale.walletAmount)}',
                ),
                StatusChip(
                  text:
                      '${'Instapay'.tr()} ${FormatHelper.number(sale.instapayAmount)}',
                ),
              ],
            ),
            CreatedByLine(name: sale.createdByName, date: sale.createdAt),
          ],
        ),
      ),
    );
  }
}
