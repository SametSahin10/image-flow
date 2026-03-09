import 'dart:io';

import 'package:codeway_image_processing/enums.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get_utils/get_utils.dart';
import 'package:intl/intl.dart';

class ImageMetadataWidget extends StatelessWidget {
  final ProcessedImage image;

  const ImageMetadataWidget({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final file = File(image.localPath);

    final formattedDate = DateFormat.yMMMd().format(image.createdAt);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MetadataListItem(
          icon: image.processingType == ProcessingType.document
              ? Icons.document_scanner_outlined
              : Icons.face,
          text: image.processingType.name.capitalizeFirst,
        ),
        const SizedBox(height: 8),
        MetadataListItem(icon: Icons.timer_sharp, text: formattedDate),
        const SizedBox(height: 8),
        FutureBuilder(
          future: file.length(),
          builder: (_, snapshot) {
            final fileSizeInBytes = snapshot.data;
            if (fileSizeInBytes == null) return const SizedBox();

            final fileSizeInMb = fileSizeInBytes / (1024 * 1024);

            return MetadataListItem(
              icon: Icons.folder_open_rounded,
              text: "${fileSizeInMb.toStringAsFixed(2)}MB",
            );
          },
        ),
      ],
    );
  }
}

class MetadataListItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const MetadataListItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(fontSize: 18, fontWeight: FontWeight.w500);

    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 4),
        Text(text, style: style),
      ],
    );
  }
}
