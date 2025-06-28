import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'compress_image.dart';

class ImagePickerDialogBox extends StatelessWidget {
  const ImagePickerDialogBox({
    super.key,
    this.title,
    this.titleText,
    this.titleTextSize,
    this.titleStyle,
    this.cameraTitleText,
    this.cameraTextStyle,
    this.galleryTitleText,
    this.galleryTextStyle,
    this.cancelText,
    this.cancelTextStyle,
  });

  final Widget? title;
  final String? titleText;
  final TextStyle? titleStyle;
  final double? titleTextSize;
  final String? cameraTitleText;
  final TextStyle? cameraTextStyle;
  final String? galleryTitleText;
  final TextStyle? galleryTextStyle;
  final String? cancelText;
  final TextStyle? cancelTextStyle;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      title: title ??
          Text(
            titleText ?? "Please choose your media",
            style: titleStyle ?? const TextStyle(fontSize: 16.0),
          ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(
              Icons.camera_alt,
            ),
            title: Text(
              cameraTitleText ?? "Take a picture",
              style: cameraTextStyle,
            ),
            onTap: () async {
              XFile? file = await ImagePicker().pickImage(source: ImageSource.camera);
              if (file != null) {
                final compressedImage = await compressImageMb(file, 2);
                if (compressedImage != null) {
                  if (context.mounted) {
                    Navigator.of(context).pop(compressedImage);
                  }
                } else {
                  // showToast('Please pick another image!');
                }
              } else {
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              }
            },
          ),
          ListTile(
            onTap: () async {
              XFile? file = await ImagePicker().pickImage(source: ImageSource.gallery);
              if (file != null) {
                final compressedImage = await compressImageMb(file, 2);
                if (compressedImage != null) {
                  if (context.mounted) {
                    Navigator.of(context).pop(compressedImage);
                  }
                } else {
                  // showToast('Please pick another image!');
                }
              } else {
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              }
            },
            leading: const Icon(
              Icons.photo,
            ),
            title: Text(galleryTitleText ?? "Choose from gallery", style: galleryTextStyle),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Container(
            padding: const EdgeInsets.all(14.0),
            child: Text(cancelText ?? "Cancel", style: cancelTextStyle),
          ),
        ),
      ],
    );
  }
}
