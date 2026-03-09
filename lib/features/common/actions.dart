import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:codeway_image_processing/features/common/presentation/state/processed_image_controller.dart';
import 'package:codeway_image_processing/features/common/presentation/widgets/choose_image_source_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:image_picker/image_picker.dart';

Future<ImageSource?> showImageSourceDialog(BuildContext context) {
  return showDialog<ImageSource>(
    context: context,
    builder: (_) => ChooseImageSourceDialog(),
  );
}

void showDeleteImageDialog({
  required BuildContext context,
  required ProcessedImage image,
  VoidCallback? onDelete,
}) {
  Get.defaultDialog(
    title: "Confirm delete",
    middleText: "Are you sure you want to delete?",
    textConfirm: "Yes",
    textCancel: "No",
    onConfirm: () {
      Navigator.of(context).pop();
      Get.find<ProcessedImageController>().deleteProcessedImage(image);
      onDelete?.call();
    },
    onCancel: () {
      Navigator.of(context).pop();
    },
  );
}
