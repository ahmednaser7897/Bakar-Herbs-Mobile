import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/offers/controller/offers_cubit.dart';
import 'package:bakar_herbs/features/offers/data/enums/offer_type.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  Color _color(String? state) => switch (state) {
    'Running' => AppColors.green,
    'Scheduled' => AppColors.blue,
    _ => AppColors.grey,
  };

  @override
  Widget build(BuildContext context) {
    return AppListScreen<OffersCubit, OfferModel>(
      title: 'Offers'.tr(),
      create: getIt.call,
      addText: 'New offer'.tr(),
      emptyTitle: 'No offers yet'.tr(),
      onAdd: (context) => Navigator.pushNamed(context, Routes.offerForm),
      itemBuilder: (context, offer, cubit) => AppCard(
        onTap: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.offerForm,
            arguments: offer,
          );
          if (saved == true) cubit.getAll();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    offer.name ?? '',
                    style: AppTextStyle.subTitle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                StatusChip(
                  text: (offer.state ?? '').tr(),
                  color: _color(offer.state),
                ),
              ],
            ),
            Text(
              '${offer.type?.title ?? ''} • ${(offer.items ?? []).map((x) => x.productName).join('، ')}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.subBody,
            ),
            InfoLine(
              label: 'Before'.tr(),
              value: FormatHelper.money(offer.normalPrice),
            ),
            InfoLine(
              label: 'After'.tr(),
              value: FormatHelper.money(offer.offerPrice),
              color: AppColors.green,
              isBold: true,
            ),
            Text(
              '${'From'.tr()} ${FormatHelper.date(offer.startsAt)} ${'to'.tr()} ${FormatHelper.date(offer.endsAt)}',
              style: AppTextStyle.smallBody,
            ),
            if (offer.isBelowCost == true)
              NoteBox(
                text: 'This offer is below the cost'.tr(),
                color: AppColors.error,
                icon: Icons.warning_amber_rounded,
              ),
          ],
        ),
      ),
    );
  }
}
