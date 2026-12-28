import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/expenses/controller/advances_cubit.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_advance_model.dart';

class AdvancesScreen extends StatelessWidget {
  const AdvancesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<AdvancesCubit, WorkerAdvanceModel>(
      title: 'Workers\' advances'.tr(),
      create: () =>
          getIt<AdvancesCubit>()
            ..filters.addAll(MonthBar.query(DateTime.now())),
      hasSearch: false,
      emptyTitle: 'No advances in this month'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.advanceForm),
      header: (cubit) =>
          MonthBar(month: cubit.month, onChanged: cubit.setMonth),
      itemBuilder: (context, item, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.advanceForm,
            arguments: item,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLine(
              label: item.workerName ?? '',
              value: FormatHelper.money(item.amount),
              isBold: true,
            ),
            InfoLine(
              label: 'Date'.tr(),
              value: FormatHelper.date(item.advanceDate),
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
