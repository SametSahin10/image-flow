import 'package:codeway_image_processing/features/common/presentation/widgets/processed_image_widget.dart';
import 'package:codeway_image_processing/features/common/presentation/widgets/processed_images_list_error_widget.dart';
import 'package:codeway_image_processing/features/common/presentation/state/processed_image_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class ProcessedImagesList extends StatelessWidget {
  const ProcessedImagesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final imageController = Get.put(ProcessedImageController());
      final isLoading = imageController.isLoading.value;

      if (isLoading) {
        return Center(child: CircularProgressIndicator());
      }

      final images = imageController.processedImages.value;

      if (imageController.errorOccurred.value) {
        return Center(child: ProcessedImagesListErrorWidget());
      }

      if (images.isEmpty) {
        return Center(child: Text("No images"));
      }

      return ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        itemCount: images.length,
        separatorBuilder: (_, _) => SizedBox(height: 8),
        itemBuilder: (context, index) {
          final image = images[index];
          return ProcessedImageWidget(image: image);
        },
      );
    });
  }
}
