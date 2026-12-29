import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';

// The user's picture, or the first letter of the name when there is none
class UserAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double size;
  final bool showBigImageOnTap;
  const UserAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    this.size = 44,
    this.showBigImageOnTap = false,
  });

  @override
  Widget build(BuildContext context) {
    final letter = (name ?? '').trim().characters.firstOrNull;
    return ClipOval(
      child: (imageUrl ?? '').isNotEmpty
          ? AppNetworkImage(
              uri: ApiUrls.getImageLink(imageUrl),
              width: size,
              height: size,
              showBigImageOnTap: showBigImageOnTap,
            )
          : Container(
              width: size,
              height: size,
              color: AppColors.backGround3,
              alignment: Alignment.center,
              child: letter == null
                  ? Icon(
                      Icons.person_rounded,
                      size: size * .6,
                      color: AppColors.primary,
                    )
                  : Text(
                      letter,
                      style: AppTextStyle.title.copyWith(
                        fontSize: size * .42,
                        height: 1.2,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
    );
  }
}
