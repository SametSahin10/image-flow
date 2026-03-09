import 'package:codeway_image_processing/features/common/actions.dart';
import 'package:codeway_image_processing/features/common/presentation/widgets/image_metadata_widget.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class FaceDetailScreen extends StatelessWidget {
  final ProcessedImage processedImage;

  const FaceDetailScreen({super.key, required this.processedImage});

  @override
  Widget build(BuildContext context) {
    final filePath = processedImage.localPath;
    final file = File(filePath);

    return Scaffold(
      appBar: AppBar(
        title: Text("Face Result"),
        actions: [
          IconButton(
            onPressed: () {
              showDeleteImageDialog(
                context: context,
                image: processedImage,
                onDelete: () => Navigator.of(context).pop(),
              );
            },
            icon: Icon(Icons.delete),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: Hero(
                tag: processedImage.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(file, fit: BoxFit.cover),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: ImageMetadataWidget(image: processedImage),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
