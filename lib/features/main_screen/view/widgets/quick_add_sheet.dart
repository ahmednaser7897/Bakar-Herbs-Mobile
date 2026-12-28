import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';

// The things done every day, one tap from anywhere. Gives back the chosen route.
Future<String?> showQuickAddSheet(BuildContext context) async {
  final List<(String, IconData, String, Color)> actions = [
    (
      'Customer invoice',
      Icons.receipt_long_rounded,
      Routes.customerInvoiceForm,
      AppColors.primary,
    ),
    (
      "Day's sales",
      Icons.point_of_sale_rounded,
      Routes.dailySaleForm,
      AppColors.secondary,
    ),
    (
      'Purchase invoice',
      Icons.local_shipping_rounded,
      Routes.purchaseInvoiceForm,
      AppColors.burgundy,
    ),
    ('Expense', Icons.payments_rounded, Routes.expenseForm, AppColors.orange),
    (
      'Supplier payment',
      Icons.handshake_rounded,
      Routes.paymentForm,
      AppColors.gold,
    ),
    (
      'Shortage',
      Icons.playlist_add_rounded,
      Routes.shortageForm,
      AppColors.blue,
    ),
  ];
  return await showAppBottomSheet(
    context: context,
    title: 'What do you want to add?'.tr(),
    body: Builder(
      builder: (context) => GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: .95,
        children: [
          for (final (title, icon, route, color) in actions)
            Material(
              color: color.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.pop(context, route),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: color, size: 9.w),
                      const SizedBox(height: 8),
                      Text(
                        title.tr(),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: AppTextStyle.subBody.copyWith(
                          color: AppColors.textMain,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
