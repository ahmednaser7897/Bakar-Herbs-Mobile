import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/luanch_url.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/addresses/data/models/address_model.dart';
import 'package:bakar_herbs/features/addresses/data/repository/addresses_repository.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My addresses'.tr()),
      body: AppLoadView<List<AddressModel>>(
        request: getIt<AddressesRepository>().getAddresses,
        builder: (context, addresses, reload) {
          Future<void> openForm([AddressModel? address]) async {
            final saved = await Navigator.pushNamed(
              context,
              Routes.addressForm,
              arguments: {'address': address},
            );
            if (saved == true) reload();
          }

          return Column(
            children: [
              AddRow(text: 'Add an address'.tr(), onTap: openForm),
              if (addresses.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    'No addresses yet. You can add more than one'.tr(),
                    style: AppTextStyle.body,
                  ),
                ),
              for (final address in addresses)
                _AddressCard(address: address, onTap: () => openForm(address)),
            ],
          );
        },
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final AddressModel address;
  final VoidCallback onTap;
  const _AddressCard({required this.address, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final latitude = address.latitude;
    final longitude = address.longitude;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          const Icon(Icons.location_on_rounded, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        address.label ?? address.city ?? '',
                        style: AppTextStyle.subTitle,
                      ),
                    ),
                    if (address.isDefault == true) ...[
                      const SizedBox(width: 8),
                      StatusChip(text: 'Main'.tr(), color: AppColors.green),
                    ],
                  ],
                ),
                Text(address.text, style: AppTextStyle.subBody),
                if (address.phone != null)
                  Text(address.phone!, style: AppTextStyle.subBody),
              ],
            ),
          ),
          if (latitude != null && longitude != null)
            IconButton(
              tooltip: 'Open the map'.tr(),
              icon: const Icon(Icons.map_rounded, color: AppColors.secondary),
              onPressed: () => LaunchHelper.openMap(latitude, longitude),
            ),
        ],
      ),
    );
  }
}
