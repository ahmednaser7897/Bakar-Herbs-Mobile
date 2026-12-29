import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AppNetworkImage(
                  uri: ApiUrls.getImageLink(product.imageUrls?.firstOrNull),
                  width: 62,
                  height: 62,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.subTitle.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      [
                        product.categoryName,
                        product.brandName,
                      ].whereType<String>().join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.subBody,
                    ),
                    Wrap(
                      spacing: 6,
                      children: [
                        if (product.offer != null)
                          StatusChip(
                            text: 'Offer'.tr(),
                            color: AppColors.green,
                            icon: Icons.local_offer_rounded,
                          ),
                        if (product.priceReviewNeeded == true)
                          StatusChip(
                            text: 'Cost went up'.tr(),
                            color: AppColors.error,
                          ),
                        if (product.isActive == false)
                          StatusChip(
                            text: 'Stopped'.tr(),
                            color: AppColors.grey,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    FormatHelper.money(product.retailPrice),
                    style: AppTextStyle.subTitle.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    product.baseUnitName ?? '',
                    style: AppTextStyle.smallBody,
                  ),
                ],
              ),
            ],
          ),
          if (product.wholesalePrice != null) _wholesale(),
        ],
      ),
    );
  }

  // The wholesale price: "box (10 pieces) .... 340 (34 / piece)"
  Widget _wholesale() {
    final pack = product.wholesalePacks.firstOrNull;
    final unit = product.baseUnitName ?? '';
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.backGround3.withValues(alpha: .6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              pack != null
                  ? '${'Wholesale'.tr()}: ${pack.unitName} (${FormatHelper.quantity(pack.baseQuantity)} $unit)'
                  : '${'Wholesale, from'.tr()} ${FormatHelper.quantity(product.wholesaleMinQty)} $unit',
              style: AppTextStyle.subBody,
            ),
          ),
          const SizedBox(width: 6),
          if (pack != null) ...[
            Text(
              FormatHelper.money(pack.wholesalePrice),
              style: AppTextStyle.body.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              width: 1,
              height: 16,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              color: AppColors.secondary.withValues(alpha: .4),
            ),
          ],
          // For one unit, inside the pack or from the smallest quantity
          Text(
            '${FormatHelper.money(product.wholesalePrice)} / $unit',
            style: AppTextStyle.body.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
