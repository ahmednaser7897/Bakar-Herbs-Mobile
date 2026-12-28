import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/empty_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/reports/data/models/report_model.dart';
import 'package:bakar_herbs/features/reports/data/repository/reports_repository.dart';

class ExpiringScreen extends StatelessWidget {
  const ExpiringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ReportsRepository>();
    return Scaffold(
      appBar: CustomAppBar(title: 'Products that expire soon'.tr()),
      body: AppLoadView<List<ExpiringItemModel>>(
        request: repository.getExpiringItems,
        builder: (context, items, reload) {
          if (items.isEmpty) {
            return EmptyScreen(title: 'Nothing expires soon'.tr());
          }
          return Column(
            children: [
              for (final item in items)
                AppCard(
                  onTap: () => Navigator.pushNamed(
                    context,
                    Routes.purchaseInvoiceDetails,
                    arguments: item.purchaseInvoiceId,
                  ),
                  child: Column(
                    children: [
                      InfoLine(
                        label: item.productName ?? '',
                        value: (item.daysLeft ?? 0) < 0
                            ? 'Expired'.tr()
                            : '${item.daysLeft} ${'days left'.tr()}',
                        color: (item.daysLeft ?? 0) < 8
                            ? AppColors.error
                            : AppColors.orange,
                        isBold: true,
                      ),
                      InfoLine(
                        label: 'Expires on'.tr(),
                        value: FormatHelper.date(item.expiryDate),
                      ),
                      InfoLine(
                        label:
                            '${'Bought'.tr()} ${FormatHelper.quantity(item.quantity)} ${item.unitName}',
                        value:
                            '${item.supplierName ?? ''} ${FormatHelper.date(item.purchaseDate)}',
                      ),
                      const SizedBox(height: 8),
                      AppSaveButton(
                        text: 'Sold or thrown away, hide it'.tr(),
                        color: AppColors.backGround3,
                        txtcolor: AppColors.textMain,
                        onSave: () => repository.setExpiringHandled(item.id!),
                        onSuccess: (_) => reload(),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
