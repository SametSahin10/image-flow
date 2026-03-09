import 'package:codeway_image_processing/features/common/presentation/state/processed_image_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/state_manager.dart';

class ProcessedImagesListErrorWidget extends StatelessWidget {
  const ProcessedImagesListErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final imageController = Get.put(ProcessedImageController());

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(imageController.errorText.value),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              imageController.getAllProcessedImages();
            },
            child: Text("Try again"),
          ),
        ],
      );
    });
  }
}
