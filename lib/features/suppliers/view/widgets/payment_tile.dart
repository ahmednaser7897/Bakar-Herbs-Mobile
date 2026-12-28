import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_payment_model.dart';

class PaymentTile extends StatelessWidget {
  final SupplierPaymentModel payment;
  final VoidCallback? onTap;
  const PaymentTile({super.key, required this.payment, this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoLine(
            label:
                '${FormatHelper.date(payment.paidAt)} • ${payment.method?.title ?? ''}',
            value: FormatHelper.money(payment.amount),
            color: AppColors.green,
            isBold: true,
          ),
          InfoLine(
            label: payment.purchaseInvoiceId == null
                ? 'On the account'.tr()
                : '${'For the order of'.tr()} ${FormatHelper.date(payment.purchaseInvoiceDate)}',
            value: payment.details ?? '',
          ),
          CreatedByLine(name: payment.createdByName, date: payment.createdAt),
        ],
      ),
    );
  }
}
