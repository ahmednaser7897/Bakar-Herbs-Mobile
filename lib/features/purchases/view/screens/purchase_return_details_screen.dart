import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_return_model.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_line_tile.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';

class PurchaseReturnDetailsScreen extends StatelessWidget {
  final int id;
  const PurchaseReturnDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Return to the supplier'.tr()),
      body: AppLoadView<PurchaseReturnModel>(
        request: () => getIt<PurchasesRepository>().getPurchaseReturn(id),
        builder: (context, item, reload) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(item.supplierName ?? '', style: AppTextStyle.subHeadline),
            const SizedBox(height: 10),
            AppCard(
              child: Column(
                children: [
                  InfoLine(
                    label: 'Date'.tr(),
                    value: FormatHelper.date(item.returnDate),
                  ),
                  InfoLine(
                    label: 'Value of the return'.tr(),
                    value: FormatHelper.money(item.total),
                    isBold: true,
                  ),
                  if ((item.refundAmount ?? 0) > 0)
                    InfoLine(
                      label: 'Money that came back'.tr(),
                      value:
                          '${FormatHelper.money(item.refundAmount)} (${item.refundMethod?.title ?? ''})',
                    ),
                  if ((item.notes ?? '').isNotEmpty)
                    InfoLine(label: 'Notes'.tr(), value: item.notes!),
                ],
              ),
            ),
            SectionTitle(title: 'Products'.tr()),
            for (final line in item.items ?? []) PurchaseLineTile(line: line),
            CreatedByLine(name: item.createdByName, date: item.createdAt),
            const SizedBox(height: 16),
            AppDeleteButton(
              title: 'Delete this return?'.tr(),
              onDelete: () =>
                  getIt<PurchasesRepository>().deletePurchaseReturn(id),
            ),
          ],
        ),
      ),
    );
  }
}
