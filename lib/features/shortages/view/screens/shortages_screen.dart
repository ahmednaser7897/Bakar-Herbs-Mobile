import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/shortages/controller/shortages_cubit.dart';
import 'package:bakar_herbs/features/shortages/data/enums/shortage_type.dart';
import 'package:bakar_herbs/features/shortages/data/models/shortage_model.dart';
import 'package:bakar_herbs/features/shortages/data/repository/shortages_repository.dart';

class ShortagesScreen extends StatelessWidget {
  const ShortagesScreen({super.key});

  Future<void> _resolve(ShortageModel item, ShortagesCubit cubit) async {
    final result = await getIt<ShortagesRepository>().setShortageResolved(
      item.id!,
      item.resolvedAt == null,
    );
    result.fold(
      (l) => CustomToast.show(message: l.message, type: ToastType.error),
      (r) => cubit.getAll(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppListScreen<ShortagesCubit, ShortageModel>(
      title: 'Shortages'.tr(),
      create: getIt.call,
      emptyTitle: 'Nothing is missing'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.shortageForm),
      header: (cubit) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: ChoiceChips<bool>(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          items: const [false, true],
          value: cubit.filters['resolved'] ?? false,
          title: (resolved) => resolved ? 'Bought'.tr() : 'To buy'.tr(),
          onChanged: (resolved) => cubit.setFilter('resolved', resolved),
        ),
      ),
      itemBuilder: (context, item, cubit) => AppCard(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 14, 8),
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.shortageForm,
            arguments: item,
          );
          if (saved == true) cubit.getAll();
        },
        child: Row(
          children: [
            Checkbox(
              value: item.resolvedAt != null,
              shape: const CircleBorder(),
              onChanged: (_) => _resolve(item, cubit),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? '',
                    style: AppTextStyle.subTitle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    [
                      if (item.quantity != null)
                        '${FormatHelper.quantity(item.quantity)} ${item.unitName ?? ''}',
                      if (item.supplierName != null) item.supplierName!,
                      if ((item.notes ?? '').isNotEmpty) item.notes!,
                    ].join(' • '),
                    style: AppTextStyle.subBody,
                  ),
                ],
              ),
            ),
            StatusChip(
              text: item.type?.title ?? '',
              color: item.type == ShortageType.newItem
                  ? AppColors.blue
                  : AppColors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
