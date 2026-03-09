import 'package:codeway_image_processing/features/common/presentation/widgets/image_source_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChooseImageSourceDialog extends StatelessWidget {
  const ChooseImageSourceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Choose Source"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageSourceButton(
            icon: Icon(Icons.photo_camera),
            label: "Camera",
            onPressed: () {
              Navigator.of(context).pop(ImageSource.camera);
            },
          ),
          ImageSourceButton(
            icon: Icon(Icons.photo),
            label: "Gallery",
            onPressed: () {
              Navigator.of(context).pop(ImageSource.gallery);
            },
          ),
        ],
      ),
    );
  }
}
