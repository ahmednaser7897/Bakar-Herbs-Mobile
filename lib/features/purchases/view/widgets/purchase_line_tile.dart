import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';

class PurchaseLineTile extends StatelessWidget {
  final PurchaseLineModel line;
  final VoidCallback? onTap;
  const PurchaseLineTile({super.key, required this.line, this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        children: [
          InfoLine(
            label: line.productName ?? '',
            value: FormatHelper.money(line.lineTotal),
            isBold: true,
          ),
          InfoLine(
            label:
                '${FormatHelper.quantity(line.quantity)} ${line.unitName} × ${FormatHelper.number(line.unitPrice)}',
            value: line.expiryDate == null
                ? ''
                : '${'Expires on'.tr()} ${FormatHelper.date(line.expiryDate)}',
          ),
        ],
      ),
    );
  }
}
