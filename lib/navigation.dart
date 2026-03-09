import 'dart:typed_data';

import 'package:codeway_image_processing/features/document_scan/presentation/screens/document_detail_screen.dart';
import 'package:codeway_image_processing/features/document_scan/presentation/screens/document_result_screen.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:codeway_image_processing/features/document_scan/presentation/screens/search_in_text_screen.dart';
import 'package:codeway_image_processing/features/face_detection/presentation/screens/face_detail_screen.dart';
import 'package:codeway_image_processing/features/face_detection/presentation/screens/face_result_screen.dart';
import 'package:codeway_image_processing/features/common/presentation/screens/camera_preview_screen.dart';
import 'package:codeway_image_processing/features/common/presentation/screens/processing_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

Future<XFile?> pushCameraPreviewScreen(NavigatorState navigator) async {
  return navigator.push<XFile>(
    MaterialPageRoute(
      builder: (_) {
        return CameraPreviewScreen();
      },
    ),
  );
}

Future<dynamic> pushFaceResultScreen(
  NavigatorState navigator,
  String originalFileName,
  Uint8List before,
  Uint8List after,
) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) {
        return FaceResultScreen(
          originalFileName: originalFileName,
          before: before,
          after: after,
        );
      },
    ),
  );
}

Future<dynamic> pushDocumentResultScreen(
  NavigatorState navigator,
  String recognizedText,
  String documentTitle,
  String filePath,
  Uint8List pdfFile,
) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) {
        return DocumentResultScreen(
          recognizedText: recognizedText,
          documentTitle: documentTitle,
          filePath: filePath,
          pdfFile: pdfFile,
        );
      },
    ),
  );
}

Future<dynamic> pushProcessingScreen(NavigatorState navigator) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) {
        return ProcessingScreen();
      },
    ),
  );
}

Future<dynamic> pushDocumentDetailScreen(
  NavigatorState navigator,
  ProcessedImage processedImage,
) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) {
        return DocumentDetailScreen(processedImage: processedImage);
      },
    ),
  );
}

Future<dynamic> pushFaceDetailScreen(
  NavigatorState navigator,
  ProcessedImage processedImage,
) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) {
        return FaceDetailScreen(processedImage: processedImage);
      },
    ),
  );
}

Future<dynamic> pushSearchInTextScreen(
  NavigatorState navigator,
  String recognizedText,
) async {
  return navigator.push(
    MaterialPageRoute(
      builder: (_) => SearchInTextScreen(recognizedText: recognizedText),
    ),
  );
}
