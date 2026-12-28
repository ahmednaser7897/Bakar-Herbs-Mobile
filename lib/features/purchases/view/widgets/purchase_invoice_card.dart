import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';

class PurchaseInvoiceCard extends StatelessWidget {
  final PurchaseInvoiceModel invoice;
  final VoidCallback onTap;
  const PurchaseInvoiceCard({
    super.key,
    required this.invoice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invoice.supplierName ?? 'Without a supplier'.tr(),
                  style: AppTextStyle.subTitle.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  invoice.isOpeningBalance == true
                      ? 'Opening balance'.tr()
                      : invoice.summary ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.subBody,
                ),
                Text(
                  '${FormatHelper.date(invoice.invoiceDate)} • ${'Total'.tr()} ${FormatHelper.money(invoice.total)}',
                  style: AppTextStyle.subBody,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          RemainingAmount(value: invoice.remaining),
        ],
      ),
    );
  }
}
