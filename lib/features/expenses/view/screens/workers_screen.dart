import 'package:bakar_herbs/core/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/expenses/controller/workers_cubit.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_model.dart';

class WorkersScreen extends StatelessWidget {
  const WorkersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<WorkersCubit, WorkerModel>(
      title: 'Workers'.tr(),
      create: getIt.call,
      emptyTitle: 'No workers yet'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.workerForm),

      itemBuilder: (context, item, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.workerForm,
            arguments: item,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLine(
              label: item.name ?? '',
              value: item.isActive == true ? '' : 'Left the work'.tr(),
              isBold: true,
            ),
            if (item.salary != null)
              InfoLine(
                label: 'Salary'.tr(),
                value: FormatHelper.money(item.salary),
              ),
            InfoLine(
              label: 'Advances not deducted yet'.tr(),
              value: FormatHelper.money(item.advancesRemaining),
              color: (item.advancesRemaining ?? 0) > 0
                  ? AppColors.burgundy
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
