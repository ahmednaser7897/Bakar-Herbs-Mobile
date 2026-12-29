import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';

// A wholesale price. "pack" is null when the price is for one unit
typedef WholesaleLine = ({String? pack, double quantity, double price});

// What is earned from one unit in retail, one in wholesale, and a whole pack
class ProfitLines extends StatelessWidget {
  final String unit;
  final double? cost;
  final double? retail;
  final List<WholesaleLine> wholesale;
  const ProfitLines({
    super.key,
    required this.unit,
    required this.cost,
    required this.retail,
    this.wholesale = const [],
  });

  bool get isLoss =>
      cost != null &&
      ((retail != null && retail! < cost!) ||
          wholesale.any((x) => x.price < cost! * x.quantity - 0.005));

  Widget _line(String label, double profit) => InfoLine(
    label: label,
    value: FormatHelper.money(profit),
    color: profit < 0 ? AppColors.error : AppColors.green,
    isBold: true,
  );

  @override
  Widget build(BuildContext context) {
    if (cost == null || (retail == null && wholesale.isEmpty)) {
      return const SizedBox();
    }
    final lines = Column(
      children: [
        if (retail != null)
          _line('${'Retail profit for one'.tr()} $unit', retail! - cost!),
        for (final line in wholesale) ...[
          _line(
            [
              'Wholesale profit for one'.tr(),
              unit,
              // Each pack may give a different price for the unit
              if (wholesale.length > 1) '(${line.pack})',
            ].join(' '),
            line.price / line.quantity - cost!,
          ),
          if (line.pack != null)
            _line(
              '${'Wholesale profit for one'.tr()} ${line.pack}',
              line.price - cost! * line.quantity,
            ),
        ],
      ],
    );
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: (isLoss ? AppColors.error : AppColors.green).withValues(
          alpha: .08,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          lines,
          if (isLoss)
            NoteBox(
              text: 'A selling price is less than the cost'.tr(),
              color: AppColors.error,
              icon: Icons.warning_amber_rounded,
            ),
        ],
      ),
    );
  }
}
