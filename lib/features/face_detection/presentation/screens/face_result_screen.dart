import 'dart:typed_data';

import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/presentation/state/processed_image_controller.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:codeway_image_processing/enums.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class FaceResultScreen extends StatelessWidget {
  final String originalFileName;
  final Uint8List before;
  final Uint8List after;

  const FaceResultScreen({
    super.key,
    required this.originalFileName,
    required this.before,
    required this.after,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Face Result")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [Text("Before"), Image.memory(before)],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(children: [Text("After"), Image.memory(after)]),
                ),
              ],
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.only(bottom: 12),
              width: double.infinity,
              height: 64,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.deepPurple,
                ),
                onPressed: () async {
                  final navigator = Navigator.of(context);

                  final baseDir = await getApplicationDocumentsDirectory();

                  final fullPath = p.join(baseDir.path, "black-and-white");
                  final directory = Directory(fullPath);
                  final directoryExists = await directory.exists();

                  if (!directoryExists) {
                    await directory.create(recursive: true);
                  }

                  final fileName = "${originalFileName}_faces_black_and_white";
                  final filePath = p.join(fullPath, fileName);
                  final file = File(filePath);
                  await file.writeAsBytes(after);

                  debugPrint("File saved at: ${file.path}");

                  Get.find<ProcessedImageController>().addProcessedImage(
                    ProcessedImageDto(
                      localPath: filePath,
                      thumbnailPath: filePath,
                      processingType: ProcessingType.face,
                      createdAt: DateTime.now(),
                    ),
                  );

                  navigator.pop();
                },
                child: Text("Done", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
