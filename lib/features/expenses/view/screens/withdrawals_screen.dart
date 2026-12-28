import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/expenses/controller/withdrawals_cubit.dart';
import 'package:bakar_herbs/features/expenses/data/models/owner_withdrawal_model.dart';

class WithdrawalsScreen extends StatelessWidget {
  const WithdrawalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<WithdrawalsCubit, OwnerWithdrawalModel>(
      title: 'Owner\'s withdrawals'.tr(),
      create: () =>
          getIt<WithdrawalsCubit>()
            ..filters.addAll(MonthBar.query(DateTime.now())),
      hasSearch: false,
      emptyTitle: 'No withdrawals in this month'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.withdrawalForm),
      header: (cubit) =>
          MonthBar(month: cubit.month, onChanged: cubit.setMonth),
      itemBuilder: (context, item, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.withdrawalForm,
            arguments: item,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLine(
              label: FormatHelper.date(item.withdrawalDate),
              value: FormatHelper.money(item.amount),
              isBold: true,
            ),
            if ((item.notes ?? '').isNotEmpty)
              InfoLine(label: 'Notes'.tr(), value: item.notes!),
            CreatedByLine(name: item.createdByName, date: item.createdAt),
          ],
        ),
      ),
    );
  }
}
