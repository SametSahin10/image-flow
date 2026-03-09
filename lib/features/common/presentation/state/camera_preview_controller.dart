import 'package:camera/camera.dart';
import 'package:get_x/get.dart';

class CameraPreviewController extends GetxController {
  var isInitialized = false.obs;
  late CameraController cameraController;

  @override
  void onInit() {
    initializeCamera();
    super.onInit();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  void initializeCamera() async {
    final cameras = await availableCameras();

    if (cameras.isNotEmpty) {
      cameraController = CameraController(
        cameras[0],
        ResolutionPreset.max,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await cameraController.initialize();

      isInitialized.value = true;
    }
  }
}
