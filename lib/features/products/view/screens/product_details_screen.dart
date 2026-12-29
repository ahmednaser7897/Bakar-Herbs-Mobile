import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:bakar_herbs/features/products/data/repository/products_repository.dart';
import 'package:bakar_herbs/features/products/view/widgets/price_group.dart';

typedef _ProductPage = ({
  ProductModel product,
  List<LastPurchaseModel> history,
});

class ProductDetailsScreen extends StatelessWidget {
  final int id;
  const ProductDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ProductsRepository>();
    return Scaffold(
      appBar: CustomAppBar(title: 'Product details'.tr()),
      body: AppLoadView<_ProductPage>(
        request: () => loadTogether(
          [repository.getProduct(id), repository.getPriceHistory(id)],
          (data) => (
            product: data[0] as ProductModel,
            history: data[1] as List<LastPurchaseModel>? ?? [],
          ),
        ),
        builder: (context, page, reload) =>
            _content(context, page.product, page.history, reload),
      ),
    );
  }

  // "box (10 pieces)"
  String _packTitle(ProductPackModel pack, String unit) =>
      '${pack.unitName} (${FormatHelper.quantity(pack.baseQuantity)} $unit)';

  Widget _content(
    BuildContext context,
    ProductModel product,
    List<LastPurchaseModel> history,
    VoidCallback reload,
  ) {
    final repository = getIt<ProductsRepository>();
    final unit = product.baseUnitName ?? '';
    final images = product.imageUrls ?? [];
    final packs = product.packs ?? [];
    final wholesalePacks = product.wholesalePacks;
    final cost = product.lastPurchaseCost;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (images.isNotEmpty)
          SizedBox(
            height: 190,
            child: PageView(
              children: [
                for (final image in images)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: AppNetworkImage(
                        uri: ApiUrls.getImageLink(image),
                        width: double.infinity,
                        showBigImageOnTap: true,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name ?? '', style: AppTextStyle.subHeadline),
                  Text(
                    [
                      product.categoryName,
                      product.brandName,
                    ].whereType<String>().join(' • '),
                    style: AppTextStyle.body,
                  ),
                ],
              ),
            ),
            AppBarButton(
              icon: Icons.edit_rounded,
              onTap: () async {
                final saved = await Navigator.pushNamed(
                  context,
                  Routes.productForm,
                  arguments: product,
                );
                if (saved == true) reload();
              },
            ),
          ],
        ),
        if ((product.description ?? '').isNotEmpty)
          Text(product.description!, style: AppTextStyle.body),
        if (product.priceReviewNeeded == true) ...[
          NoteBox(
            text: 'The cost went up in the last purchase. Review the price.'
                .tr(),
            color: AppColors.error,
            icon: Icons.price_change_rounded,
          ),
          AppSaveButton(
            text: 'The price is fine, hide this'.tr(),
            color: AppColors.backGround3,
            txtcolor: AppColors.textMain,
            onSave: () => repository.setPriceReviewed(id),
            onSuccess: (_) => reload(),
          ),
        ],
        if (product.offer != null)
          NoteBox(
            text:
                '${'Offer'.tr()}: ${product.offer!.name} • ${FormatHelper.money(product.offer!.unitPrice)} / $unit • ${'until'.tr()} ${FormatHelper.date(product.offer!.endsAt)}',
            color: AppColors.green,
            icon: Icons.local_offer_rounded,
          ),
        SectionTitle(title: 'Prices'.tr()),
        PriceGroup(
          title: 'Retail'.tr(),
          icon: Icons.shopping_basket_rounded,
          color: AppColors.primary,
          items: [
            (
              title: unit,
              price: product.retailPrice ?? 0,
              profit: product.retailProfit,
            ),
            for (final pack in packs)
              (
                title: _packTitle(pack, unit),
                price: pack.retailPrice ?? 0,
                profit: pack.cost == null
                    ? null
                    : pack.retailPrice! - pack.cost!,
              ),
          ],
        ),
        if (wholesalePacks.isEmpty && product.wholesalePrice != null)
          PriceGroup(
            title: 'Wholesale'.tr(),
            note:
                '${'from the first'.tr()} ${FormatHelper.quantity(product.wholesaleMinQty)} $unit',
            icon: Icons.inventory_2_rounded,
            color: AppColors.secondary,
            items: [
              (
                title: unit,
                price: product.wholesalePrice!,
                profit: product.wholesaleProfit,
              ),
            ],
          ),
        // Each pack has its price, and what one unit costs inside it
        for (final pack in wholesalePacks)
          PriceGroup(
            title: 'Wholesale'.tr(),
            icon: Icons.inventory_2_rounded,
            color: AppColors.secondary,
            items: [
              (
                title: '$unit ${'inside the pack'.tr()}',
                price: pack.wholesalePrice! / pack.baseQuantity!,
                profit: cost == null
                    ? null
                    : pack.wholesalePrice! / pack.baseQuantity! - cost,
              ),
              (
                title: _packTitle(pack, unit),
                price: pack.wholesalePrice!,
                profit: pack.wholesaleProfit,
              ),
            ],
          ),
        if (cost != null)
          PriceGroup(
            title: 'Purchase cost'.tr(),
            icon: Icons.local_shipping_rounded,
            color: AppColors.textSub,
            items: [
              (title: unit, price: cost, profit: null),
              for (final pack in packs)
                (
                  title: _packTitle(pack, unit),
                  price: pack.cost ?? 0,
                  profit: null,
                ),
            ],
          ),
        if (product.barcode != null || product.supplierName != null)
          AppCard(
            child: Column(
              children: [
                if (product.barcode != null)
                  InfoLine(label: 'Barcode'.tr(), value: product.barcode!),
                if (product.supplierName != null)
                  InfoLine(
                    label: 'Supplier'.tr(),
                    value: product.supplierName!,
                  ),
              ],
            ),
          ),
        if (history.isNotEmpty) ...[
          SectionTitle(title: 'Purchase price history'.tr()),
          for (final line in history)
            AppCard(
              onTap: () => Navigator.pushNamed(
                context,
                Routes.purchaseInvoiceDetails,
                arguments: line.purchaseInvoiceId,
              ),
              child: Column(
                children: [
                  InfoLine(
                    label: FormatHelper.date(line.invoiceDate),
                    value: '${FormatHelper.money(line.unitCost)} / $unit',
                    isBold: true,
                  ),
                  InfoLine(
                    label: line.supplierName ?? 'Without a supplier'.tr(),
                    value:
                        '${FormatHelper.quantity(line.quantity)} ${line.unitName} × ${FormatHelper.number(line.unitPrice)}',
                  ),
                  if ((line.invoiceDiscount ?? 0) > 0)
                    InfoLine(
                      label: 'Discount on the whole order'.tr(),
                      value: FormatHelper.money(line.invoiceDiscount),
                      color: AppColors.secondary,
                    ),
                ],
              ),
            ),
        ],
        const SizedBox(height: 12),
        AppSaveButton(
          text: product.isActive == true
              ? 'Stop selling it'.tr()
              : 'Sell it again'.tr(),
          color: AppColors.backGround3,
          txtcolor: AppColors.textMain,
          onSave: () =>
              repository.setProductActive(id, !(product.isActive ?? false)),
          onSuccess: (_) => reload(),
        ),
        const SizedBox(height: 10),
        AppDeleteButton(
          title: '${'Delete'.tr()} ${product.name}؟',
          onDelete: () => repository.deleteProduct(id),
        ),
      ],
    );
  }
}
