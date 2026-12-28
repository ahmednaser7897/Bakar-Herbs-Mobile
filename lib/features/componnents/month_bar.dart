import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';

// "< 12/2026 >", the month that a list or a report covers
class MonthBar extends StatelessWidget {
  final DateTime month;
  final ValueChanged<DateTime> onChanged;
  const MonthBar({super.key, required this.month, required this.onChanged});

  static Map<String, dynamic> query(DateTime month) => {
    'from': FormatHelper.serverDate(DateTime(month.year, month.month)),
    'to': FormatHelper.serverDate(DateTime(month.year, month.month + 1, 0)),
  };

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrent = month.year == now.year && month.month == now.month;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: 'Previous month'.tr(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            color: AppColors.primary,
            onPressed: () => onChanged(DateTime(month.year, month.month - 1)),
          ),
          SizedBox(
            width: 150,
            child: Text(
              isCurrent
                  ? 'This month'.tr()
                  : DateFormat(
                      'MMMM yyyy',
                      context.locale.languageCode,
                    ).format(month),
              textAlign: TextAlign.center,
              style: AppTextStyle.title.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: 'Next month'.tr(),
            icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
            color: AppColors.primary,
            onPressed: isCurrent
                ? null
                : () => onChanged(DateTime(month.year, month.month + 1)),
          ),
        ],
      ),
    );
  }
}
