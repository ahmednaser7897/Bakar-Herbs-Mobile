import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';
import 'package:bakar_herbs/features/lookups/data/repository/lookups_repository.dart';

// Uploads each picture when it is chosen, and keeps the paths the server gave back
class AppImagesField extends StatefulWidget {
  final String label;
  final List<String> images;
  final ValueChanged<List<String>> onChanged;
  final int max;
  const AppImagesField({
    super.key,
    required this.label,
    required this.images,
    required this.onChanged,
    this.max = 8,
  });

  @override
  State<AppImagesField> createState() => _AppImagesFieldState();
}

class _AppImagesFieldState extends State<AppImagesField> {
  bool _isUploading = false;

  Future<void> _pick(ImageSource source) async {
    Navigator.pop(context);
    final image = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 80,
    );
    if (image == null || !mounted) return;
    setState(() => _isUploading = true);
    final result = await getIt<LookupsRepository>().uploadImage(
      File(image.path),
    );
    if (!mounted) return;
    setState(() => _isUploading = false);
    result.fold(
      (l) => CustomToast.show(message: l.message, type: ToastType.error),
      (r) => widget.onChanged([...widget.images, r.data!]),
    );
  }

  void _choose() {
    FocusScope.of(context).unfocus();
    showAppBottomSheet(
      context: context,
      title: widget.label,
      body: Column(
        children: [
          ListTile(
            leading: const Icon(
              Icons.photo_camera_rounded,
              color: AppColors.primary,
            ),
            title: Text('Camera'.tr(), style: AppTextStyle.subTitle),
            onTap: () => _pick(ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(
              Icons.photo_library_rounded,
              color: AppColors.primary,
            ),
            title: Text('Gallery'.tr(), style: AppTextStyle.subTitle),
            onTap: () => _pick(ImageSource.gallery),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyle.subTitle),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final image in widget.images)
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AppNetworkImage(
                      uri: ApiUrls.getImageLink(image),
                      width: 76,
                      height: 76,
                      showBigImageOnTap: true,
                    ),
                  ),
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: GestureDetector(
                      onTap: () => widget.onChanged(
                        widget.images.where((x) => x != image).toList(),
                      ),
                      child: const CircleAvatar(
                        radius: 11,
                        backgroundColor: AppColors.error,
                        child: Icon(
                          Icons.close_rounded,
                          size: 14,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            if (widget.images.length < widget.max)
              GestureDetector(
                onTap: _isUploading ? null : _choose,
                child: Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: AppColors.backGround3,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _isUploading
                      ? const Center(child: LoaderWidget(size: 26))
                      : const Icon(
                          Icons.add_a_photo_outlined,
                          color: AppColors.primary,
                        ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
