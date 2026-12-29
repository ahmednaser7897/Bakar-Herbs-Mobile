import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/componnents/image_upload.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/user_avatar.dart';

// The picture in the middle of the form: tap it to choose another one
class UserPictureField extends StatefulWidget {
  final String? imageUrl;
  final String? name;
  final ValueChanged<String?> onChanged;
  const UserPictureField({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.onChanged,
  });

  @override
  State<UserPictureField> createState() => _UserPictureFieldState();
}

class _UserPictureFieldState extends State<UserPictureField> {
  static const double _size = 104;
  bool _isUploading = false;

  Future<void> _choose() async {
    final source = await chooseImageSource(context, 'Picture'.tr());
    if (source == null) return;
    final path = await pickAndUploadImage(
      source,
      onUploading: () {
        if (mounted) setState(() => _isUploading = true);
      },
    );
    if (!mounted) return;
    setState(() => _isUploading = false);
    if (path != null) widget.onChanged(path);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = (widget.imageUrl ?? '').isNotEmpty;
    return Column(
      children: [
        GestureDetector(
          onTap: _isUploading ? null : _choose,
          child: Stack(
            children: [
              if (_isUploading)
                const SizedBox(
                  width: _size,
                  height: _size,
                  child: Center(child: LoaderWidget(size: 34)),
                )
              else
                UserAvatar(
                  imageUrl: widget.imageUrl,
                  name: widget.name,
                  size: _size,
                ),
              const PositionedDirectional(
                bottom: 0,
                end: 0,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: AppColors.primary,
                  child: Icon(
                    Icons.photo_camera_rounded,
                    size: 17,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (hasImage && !_isUploading)
          TextButton(
            onPressed: () => widget.onChanged(null),
            child: Text(
              'Remove the picture'.tr(),
              style: AppTextStyle.body.copyWith(color: AppColors.error),
            ),
          ),
      ],
    );
  }
}
