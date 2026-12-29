import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:bakar_herbs/features/products/data/repository/products_repository.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_line_sheet.dart';

// The products of an order or a return: add, change and remove
class PurchaseLinesField extends StatelessWidget {
  final List<PurchaseLineModel> lines;
  final ValueChanged<List<PurchaseLineModel>> onChanged;
  final bool isReturn;
  const PurchaseLinesField({
    super.key,
    required this.lines,
    required this.onChanged,
    this.isReturn = false,
  });

  Future<void> _add(BuildContext context) async {
    final item = await showPickerSheet(
      context: context,
      title: 'Choose a product'.tr(),
      loader: Pickers.products,
      onAdd: (context) => Navigator.pushNamed(context, Routes.productForm),
    );
    if (item == null || !context.mounted) return;
    final line = await showPurchaseLineSheet(
      context: context,
      product: item.data as ProductModel,
      isReturn: isReturn,
    );
    if (line != null) onChanged([...lines, line]);
  }

  Future<void> _edit(BuildContext context, int index) async {
    final result = await getIt<ProductsRepository>().getProduct(
      lines[index].productId!,
    );
    if (!context.mounted) return;
    final product = result.fold((l) {
      CustomToast.show(message: l.message, type: ToastType.error);
      return null;
    }, (r) => r.data);
    if (product == null) return;
    final line = await showPurchaseLineSheet(
      context: context,
      product: product,
      line: lines[index],
      isReturn: isReturn,
    );
    if (line != null) onChanged([...lines]..[index] = line);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          title: 'Products'.tr(),
          action: lines.isEmpty ? null : '+ ${'Add a product'.tr()}',
          onAction: () => _add(context),
        ),
        if (lines.isEmpty)
          AppCard(
            margin: EdgeInsets.zero,
            color: AppColors.backGround3,
            onTap: () => _add(context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_circle_rounded, color: AppColors.primary),
                const SizedBox(width: 8),
                Text('Add a product'.tr(), style: AppTextStyle.subTitle),
              ],
            ),
          ),
        for (final (index, line) in lines.indexed)
          AppCard(
            onTap: () => _edit(context, index),
            padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.productName ?? '',
                        style: AppTextStyle.subTitle,
                      ),
                      Text(
                        '${FormatHelper.quantity(line.quantity)} ${line.unitName} × ${FormatHelper.number(line.unitPrice)}',
                        style: AppTextStyle.subBody,
                      ),
                      if (line.expiryDate != null)
                        Text(
                          '${'Expires on'.tr()} ${FormatHelper.date(line.expiryDate)}',
                          style: AppTextStyle.smallBody,
                        ),
                      if (line.prices != null)
                        Text(
                          'The selling price will be updated'.tr(),
                          style: AppTextStyle.smallBody.copyWith(
                            color: AppColors.green,
                          ),
                        ),
                    ],
                  ),
                ),
                Text(
                  FormatHelper.money(line.lineTotal),
                  style: AppTextStyle.subTitle.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: AppColors.error,
                  ),
                  onPressed: () => onChanged([...lines]..removeAt(index)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
