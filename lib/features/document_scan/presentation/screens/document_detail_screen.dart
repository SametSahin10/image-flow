import 'dart:typed_data';

import 'package:codeway_image_processing/features/common/actions.dart';
import 'package:codeway_image_processing/features/common/presentation/widgets/image_metadata_widget.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:open_file/open_file.dart';
import 'package:printing/printing.dart';

class DocumentDetailScreen extends StatelessWidget {
  final ProcessedImage processedImage;

  const DocumentDetailScreen({super.key, required this.processedImage});

  @override
  Widget build(BuildContext context) {
    final filePath = processedImage.localPath;
    final file = File(filePath);
    final fileInBytesFuture = file.readAsBytes();

    return Scaffold(
      appBar: AppBar(
        title: Text("PDF Created"),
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
      body: FutureBuilder<Uint8List>(
        future: fileInBytesFuture,
        builder: (context, asyncSnapshot) {
          final bytes = asyncSnapshot.data;
          if (bytes == null) return CircularProgressIndicator();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Expanded(child: PdfPreview(build: (_) => bytes)),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: ImageMetadataWidget(image: processedImage),
                  ),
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
                      OpenFile.open(filePath);
                    },
                    child: Text(
                      "Open PDF",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
