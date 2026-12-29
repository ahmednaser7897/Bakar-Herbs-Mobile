import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/image_upload.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';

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

  Future<void> _choose() async {
    final source = await chooseImageSource(context, widget.label);
    if (source == null) return;
    final path = await pickAndUploadImage(
      source,
      onUploading: () {
        if (mounted) setState(() => _isUploading = true);
      },
    );
    if (!mounted) return;
    setState(() => _isUploading = false);
    if (path != null) widget.onChanged([...widget.images, path]);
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
