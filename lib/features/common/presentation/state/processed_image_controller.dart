import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/add_processed_image_use_case.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/delete_processed_image_use_case.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/get_all_processed_images_use_case.dart';
import 'package:codeway_image_processing/features/common/use_case.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:flutter/foundation.dart';
import 'package:get_x/get.dart';

class ProcessedImageController extends GetxController {
  var isLoading = true.obs;

  var errorOccurred = false.obs;
  var errorText = "An error occurred.".obs;

  var processedImages = <ProcessedImage>[].obs;

  final getAllProcessedImagesUseCase = Get.find<GetAllProcessedImagesUseCase>();
  final addProcessedImageUseCase = Get.find<AddProcessedImageUseCase>();
  final deleteProcessedImageUseCase = Get.find<DeleteProcessedImageUseCase>();

  @override
  void onInit() {
    getAllProcessedImages();
    super.onInit();
  }

  void getAllProcessedImages() async {
    errorOccurred.value = false;

    try {
      final images = await getAllProcessedImagesUseCase(NoParams());
      processedImages.assignAll(images);
    } catch (exception) {
      debugPrint(exception.toString());
      errorText.value = "An error occurred while getting all images";
      errorOccurred.value = true;
    } finally {
      isLoading(false);
    }
  }

  void addProcessedImage(ProcessedImageDto dto) async {
    try {
      final model = await addProcessedImageUseCase(dto);
      processedImages.add(model);
    } on Exception catch (e) {
      debugPrint(e.toString());
      Get.snackbar(
        "Error",
        "Failed to add image",
        snackPosition: SnackPosition.bottom,
      );
    }
  }

  void deleteProcessedImage(ProcessedImage model) async {
    try {
      processedImages.remove(model);
      await deleteProcessedImageUseCase(model.id);
      Get.snackbar(
        "Success",
        "Deleted the image",
        snackPosition: SnackPosition.bottom,
      );
    } on Exception catch (e) {
      debugPrint(e.toString());
      Get.snackbar(
        "Error",
        "Failed to delete image",
        snackPosition: SnackPosition.bottom,
      );
    }
  }
}
