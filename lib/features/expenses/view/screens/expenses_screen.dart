import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/expenses/controller/expenses_cubit.dart';
import 'package:bakar_herbs/features/expenses/data/models/expense_model.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<ExpensesCubit, ExpenseModel>(
      title: 'Expenses'.tr(),
      create: () =>
          getIt<ExpensesCubit>()
            ..filters.addAll(MonthBar.query(DateTime.now())),
      emptyTitle: 'No expenses in this month'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.expenseForm),
      header: (cubit) =>
          MonthBar(month: cubit.month, onChanged: cubit.setMonth),
      itemBuilder: (context, item, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.expenseForm,
            arguments: item,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLine(
              label: item.expenseTypeName ?? '',
              value: FormatHelper.money(item.netPaid),
              isBold: true,
            ),
            InfoLine(
              label: FormatHelper.date(item.expenseDate),
              value: item.workerName ?? '',
            ),
            if ((item.advanceDeducted ?? 0) > 0)
              InfoLine(
                label: 'Taken off the advances'.tr(),
                value: FormatHelper.money(item.advanceDeducted),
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
