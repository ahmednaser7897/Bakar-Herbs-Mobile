import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';
import 'package:bakar_herbs/features/lookups/data/repository/lookups_repository.dart';

// Asks for the camera or the gallery. Null when the sheet is closed
Future<ImageSource?> chooseImageSource(
  BuildContext context,
  String title,
) async {
  FocusScope.of(context).unfocus();
  Widget option(IconData icon, String text, ImageSource source) => Builder(
    builder: (context) => ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(text.tr(), style: AppTextStyle.subTitle),
      onTap: () => Navigator.pop(context, source),
    ),
  );
  final source = await showAppBottomSheet(
    context: context,
    title: title,
    body: Column(
      children: [
        option(Icons.photo_camera_rounded, 'Camera', ImageSource.camera),
        option(Icons.photo_library_rounded, 'Gallery', ImageSource.gallery),
      ],
    ),
  );
  return source as ImageSource?;
}

// Uploads the picture, and returns the path the server gave it.
// "onUploading" is called after the picture is chosen, to show a loader.
Future<String?> pickAndUploadImage(
  ImageSource source, {
  required VoidCallback onUploading,
}) async {
  final image = await ImagePicker().pickImage(
    source: source,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 80,
  );
  if (image == null) return null;
  onUploading();
  final result = await getIt<LookupsRepository>().uploadImage(File(image.path));
  return result.fold((l) {
    CustomToast.show(message: l.message, type: ToastType.error);
    return null;
  }, (r) => r.data);
}
