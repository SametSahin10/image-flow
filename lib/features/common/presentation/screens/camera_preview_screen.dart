import 'package:camera/camera.dart';
import 'package:codeway_image_processing/features/common/presentation/state/camera_preview_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class CameraPreviewScreen extends StatelessWidget {
  const CameraPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final cameraPreviewController = Get.put(CameraPreviewController());

      if (!cameraPreviewController.isInitialized.value) {
        return Center(child: CircularProgressIndicator());
      }

      final cameraController = cameraPreviewController.cameraController;

      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(child: CameraPreview(cameraController)),
            Align(
              alignment: Alignment.bottomCenter,
              child: IconButton(
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  final picture = await cameraController.takePicture();
                  navigator.pop(picture);
                },
                icon: Icon(Icons.camera, size: 64, color: Colors.white),
              ),
            ),
          ],
        ),
      );
    });
  }
}
