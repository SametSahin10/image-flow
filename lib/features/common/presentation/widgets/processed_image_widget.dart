import 'dart:io';

import 'package:codeway_image_processing/enums.dart';
import 'package:codeway_image_processing/features/common/actions.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:codeway_image_processing/navigation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProcessedImageWidget extends StatelessWidget {
  final ProcessedImage image;

  const ProcessedImageWidget({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.yMMMd().format(image.createdAt);

    return GestureDetector(
      onTap: () {
        final navigator = Navigator.of(context);

        if (image.processingType == ProcessingType.document) {
          pushDocumentDetailScreen(navigator, image);
        } else {
          pushFaceDetailScreen(navigator, image);
        }
      },
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Hero(
              tag: image.id,
              child: Image.file(
                File(image.thumbnailPath),
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  image.processingType == ProcessingType.face
                      ? "Face Processed"
                      : "Document Scan",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Icon(Icons.timer_sharp, size: 14),
                    const SizedBox(width: 4),
                    Text(formattedDate),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton(
            itemBuilder: (_) {
              return {"Delete"}.map((choice) {
                return PopupMenuItem(value: choice, child: Text(choice));
              }).toList();
            },
            onSelected: (_) {
              showDeleteImageDialog(context: context, image: image);
            },
          ),
        ],
      ),
    );
  }
}
