import 'package:codeway_image_processing/features/common/presentation/state/processing_controller.dart';
import 'package:codeway_image_processing/features/common/presentation/widgets/processed_images_list.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("ImageFlow"),
      ),
      body: ProcessedImagesList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final processingController = Get.put(ProcessingController());
          processingController.process(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
