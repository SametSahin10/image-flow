import 'package:codeway_image_processing/features/common/presentation/state/processing_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class ProcessingScreen extends StatelessWidget {
  const ProcessingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Obx(() {
              final processingController = Get.put(ProcessingController());

              return Text(
                processingController.processingText.value,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              );
            }),
          ],
        ),
      ),
    );
  }
}
