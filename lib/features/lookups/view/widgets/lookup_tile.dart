import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/confirm_sheet.dart';

class LookupTile extends StatelessWidget {
  final String name;
  final String? subtitle;
  final String? imageUrl;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const LookupTile({
    super.key,
    required this.name,
    this.subtitle,
    this.imageUrl,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onEdit,
      child: Row(
        children: [
          if (imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AppNetworkImage(
                uri: ApiUrls.getImageLink(imageUrl),
                width: 44,
                height: 44,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyle.subTitle),
                if ((subtitle ?? '').isNotEmpty)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.subBody,
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Delete'.tr(),
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.error,
            ),
            onPressed: () async {
              final confirmed = await showConfirmSheet(
                context: context,
                title: '${'Delete'.tr()} $name؟',
                confirmText: 'Delete'.tr(),
              );
              if (confirmed) onDelete();
            },
          ),
        ],
      ),
    );
  }
}
