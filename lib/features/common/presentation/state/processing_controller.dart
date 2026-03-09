import 'dart:isolate';

import 'package:codeway_image_processing/enums.dart';
import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/presentation/state/processed_image_controller.dart';
import 'package:flutter/services.dart';
import 'package:get_x/get.dart';
import 'package:codeway_image_processing/features/common/actions.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';
import 'package:codeway_image_processing/navigation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image/image.dart' as img;
import 'package:opencv_dart/opencv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:opencv_dart/opencv_dart.dart' as cv;
import 'package:pdf/widgets.dart' as pw;

class ProcessingController extends GetxController {
  var processingText = "Processing...".obs;

  void process(BuildContext context) async {
    final navigator = Navigator.of(context);

    final imageSource = await showImageSourceDialog(context);
    if (imageSource == null) return;

    _processImage(navigator, imageSource);
  }

  Future<void> _processImage(
    NavigatorState navigator,
    ImageSource source,
  ) async {
    processingText.value = "Processing...";

    // Proceed with camera flow
    late final XFile? image;

    if (source == ImageSource.camera) {
      image = await pushCameraPreviewScreen(navigator);
    } else {
      final picker = ImagePicker();
      image = await picker.pickImage(source: source);
    }

    if (image == null) return;

    pushProcessingScreen(navigator);

    final imagePath = image.path;

    final token = RootIsolateToken.instance!;

    List<Face>? faces;

    try {
      faces = await Isolate.run(() {
        BackgroundIsolateBinaryMessenger.ensureInitialized(token);
        return _detectFacesInBackground(imagePath);
      });
    } on Exception catch (e) {
      debugPrint(e.toString());
      navigator.pop();
      Get.snackbar(
        "Error",
        "An error occurred while detecting faces",
        snackPosition: SnackPosition.bottom,
      );
      return;
    }

    if (faces != null && faces.isNotEmpty == true) {
      try {
        await _processFaces(navigator, image, faces);
      } on Exception catch (e) {
        debugPrint(e.toString());
        navigator.pop();
        Get.snackbar(
          "Error",
          "An error occurred while processing faces",
          snackPosition: SnackPosition.bottom,
        );
        return;
      }
    } else {
      try {
        await _processText(navigator, image);
      } on Exception catch (e) {
        debugPrint(e.toString());
        navigator.pop();
        Get.snackbar(
          "Error",
          "An error occurred while processing text",
          snackPosition: SnackPosition.bottom,
        );
        return;
      }
    }
  }

  Future<void> _processText(NavigatorState navigator, XFile image) async {
    processingText.value = "Processing text...";

    final imagePathForIsolates = image.path;

    final token = RootIsolateToken.instance!;

    final recognizedText = await Isolate.run(() async {
      BackgroundIsolateBinaryMessenger.ensureInitialized(token);
      final textRecognizer = TextRecognizer();
      final inputImage = InputImage.fromFilePath(imagePathForIsolates);
      final recognizedText = textRecognizer.processImage(inputImage);
      return recognizedText;
    });

    if (recognizedText.text.isEmpty) {
      Get.snackbar(
        "Error",
        "No faces or documents found",
        snackPosition: SnackPosition.bottom,
      );

      return;
    }

    final largestContourPointData = await Isolate.run(() {
      // Read the image again inside the Isolate
      final srcMat = cv.imread(imagePathForIsolates);
      final contours = ProcessingController._findContours(srcMat);

      final largestContour = ProcessingController._findTheLargestContour(
        srcMat,
        contours,
      );

      if (largestContour == null) return null;

      final pointData = largestContour
          .toList()
          .map((p) => {"x": p.x, "y": p.y})
          .toList();

      srcMat.dispose();
      contours.dispose();
      largestContour.dispose();

      return pointData;
    });

    if (largestContourPointData != null) {
      processingText.value = "Enhancing image...";

      final (success, enhancedDocInBytes) = await Isolate.run(() {
        final largestContourAsPoints = largestContourPointData
            .map((p) => cv.Point(p["x"]!, p["y"]!))
            .toList();

        final largestContour = cv.VecPoint.fromList(largestContourAsPoints);
        final srcMat = cv.imread(imagePathForIsolates);

        final enhancedDocResult = ProcessingController._getEnhancedDoc(
          srcMat,
          largestContour,
        );

        srcMat.dispose();
        largestContour.dispose();

        return enhancedDocResult;
      });

      final sanitizedText = recognizedText.text
          .replaceAll(r"[\s+]+", " ")
          .trim();

      final documentTitle =
          "${sanitizedText.split(" ")[0]} ${sanitizedText.split(" ")[1]}";

      final (finalPdf, filePath) = await _createPdfAndSave(
        enhancedDocInBytes: enhancedDocInBytes,
        imagePath: image.path,
        documentTitle: documentTitle,
      );

      processingText.value = "Done";
      await Future.delayed(const Duration(milliseconds: 300));

      // Hide the processing screen.
      navigator.pop();

      if (success) {
        pushDocumentResultScreen(
          navigator,
          sanitizedText,
          documentTitle,
          filePath,
          finalPdf,
        );
      }
    }
  }

  static cv.Contours _findContours(cv.Mat srcMat) {
    final imageInGrayScale = cv.cvtColor(srcMat, cv.COLOR_BGR2GRAY);
    final blurredImage = cv.gaussianBlur(imageInGrayScale, (5, 5), 0);
    final edges = cv.canny(blurredImage, 10, 50);

    final kernel = cv.getStructuringElement(cv.MORPH_RECT, (3, 3));
    final dilatedEdges = cv.dilate(edges, kernel);

    final (contours, hierarchy) = cv.findContours(
      dilatedEdges,
      cv.RETR_EXTERNAL,
      cv.CHAIN_APPROX_SIMPLE,
    );

    imageInGrayScale.dispose();
    blurredImage.dispose();
    edges.dispose();
    kernel.dispose();
    dilatedEdges.dispose();

    return contours;
  }

  static cv.VecPoint? _findTheLargestContour(Mat srcMat, VecVecPoint contours) {
    // Sort contours by area and pick the largest one
    final sortedIndicies = List.generate(contours.length, (i) => i);

    sortedIndicies.sort((a, b) {
      return cv.contourArea(contours[b]).compareTo(cv.contourArea(contours[a]));
    });

    final totalArea = srcMat.rows * srcMat.cols;

    for (final index in sortedIndicies) {
      final contour = contours[index];
      final area = cv.contourArea(contour);

      if (area < totalArea * 0.2) continue;

      final perimeter = cv.arcLength(contour, true);

      final approx = cv.approxPolyDP(contour, 0.02 * perimeter, true);

      if (approx.length == 4) {
        return approx;
      }
    }

    return null;
  }

  Future<(Uint8List, String)> _createPdfAndSave({
    required Uint8List enhancedDocInBytes,
    required String imagePath,
    required String documentTitle,
  }) async {
    final baseDir = await getApplicationDocumentsDirectory();

    final fullPath = p.join(baseDir.path, "documents");
    final directory = Directory(fullPath);
    final directoryExists = await directory.exists();

    if (!directoryExists) {
      await directory.create(recursive: true);
    }

    final pdf = pw.Document();
    final memoryImage = pw.MemoryImage(enhancedDocInBytes);

    pdf.addPage(pw.Page(build: (_) => pw.Center(child: pw.Image(memoryImage))));

    final finalPdf = await pdf.save();

    final fileName = "$documentTitle.pdf";
    final filePath = p.join(fullPath, fileName);
    final file = File(filePath);
    await file.writeAsBytes(finalPdf);

    debugPrint("File saved at: ${file.path}");

    Get.find<ProcessedImageController>().addProcessedImage(
      ProcessedImageDto(
        localPath: filePath,
        thumbnailPath: imagePath,
        processingType: ProcessingType.document,
        createdAt: DateTime.now(),
      ),
    );

    return (finalPdf, filePath);
  }

  static (bool, Uint8List) _getEnhancedDoc(
    Mat srcMat,
    VecPoint largestContour,
  ) {
    // 1. Sort your detected points to ensure correct orientation
    // (Top-Left, Top-Right, Bottom-Right, Bottom-Left)
    final src = sortPoints(largestContour);

    // 2. Define your destination "Perfect Rectangle" points
    final dst = cv.VecPoint.fromList([
      cv.Point(0, 0),
      cv.Point(2480, 0),
      cv.Point(2480, 3508),
      cv.Point(0, 3508),
    ]);

    // 3. Get the Matrix and Warp
    final M = cv.getPerspectiveTransform(src, dst);
    final croppedDocument = cv.warpPerspective(srcMat, M, (2480, 3508));

    // Don't forget to dispose of your temporary VecPoints!
    src.dispose();
    dst.dispose();

    // Constract enhancement
    final croppedDocInGray = cv.cvtColor(croppedDocument, cv.COLOR_BGR2GRAY);

    final enhancedDoc = cv.adaptiveThreshold(
      croppedDocInGray,
      255,
      cv.ADAPTIVE_THRESH_GAUSSIAN_C,
      cv.THRESH_BINARY,
      71,
      12,
    );

    final encodedEnhancedDoc = cv.imencode(".jpg", enhancedDoc);

    M.dispose();
    croppedDocument.dispose();
    croppedDocInGray.dispose();
    enhancedDoc.dispose();

    return encodedEnhancedDoc;
  }

  static cv.VecPoint sortPoints(cv.VecPoint points) {
    final pts = points.toList();

    // 1. Sort by (x + y)
    // Top-Left (TL) is the SMALLEST sum
    // Bottom-Right (BR) is the LARGEST sum
    pts.sort((a, b) => (a.x + a.y).compareTo(b.x + b.y));
    final tl = pts[0];
    final br = pts[3];

    // 2. The remaining two are Top-Right (TR) and Bottom-Left (BL)
    // Sort them by (x - y)
    // Top-Right will have the LARGEST (x - y) [High X, Low Y]
    // Bottom-Left will have the SMALLEST (x - y) [Low X, High Y]
    final remaining = [pts[1], pts[2]];
    remaining.sort((a, b) => (a.x - a.y).compareTo(b.x - b.y));

    final bl = remaining[0]; // Smallest diff
    final tr = remaining[1]; // Largest diff

    // Return order MUST match your 'dst' list exactly: TL, TR, BR, BL
    return cv.VecPoint.fromList([tl, tr, br, bl]);
  }

  Future<ProcessedImage?> _processFaces(
    NavigatorState navigator,
    XFile image,
    List<Face> faces,
  ) async {
    // Show a message saying no faces detected.
    if (faces.isEmpty) {
      // Hide the progress bar.
      navigator.pop();

      Get.snackbar(
        "No Faces",
        "No faces were detected in the image.",
        snackPosition: SnackPosition.bottom,
      );

      return null;
    }

    processingText.value = "Processing faces...";

    final (imageInBytes, decodedImage) = await Isolate.run(() async {
      final imageInBytes = await image.readAsBytes();
      final decodedImage = img.decodeImage(imageInBytes);
      return (imageInBytes, decodedImage);
    });

    if (decodedImage == null) {
      // Hide the progress bar.
      navigator.pop();

      Get.snackbar(
        "Error",
        "An error occurred while processing image",
        snackPosition: SnackPosition.bottom,
      );
      return null;
    }

    processingText.value = "Found ${faces.length} faces.";
    // Add a little bit of a delay so that the processing text is visible for a while
    await Future.delayed(const Duration(milliseconds: 500));

    processingText.value = "Converting faces to\nBlack & White...";

    final modifiedImageInBytes = await Isolate.run(() {
      for (final face in faces) {
        final boundingBox = face.boundingBox;

        final croppedImage = img.copyCrop(
          decodedImage,
          x: boundingBox.topLeft.dx.toInt(),
          y: boundingBox.topLeft.dy.toInt(),
          width: boundingBox.width.toInt(),
          height: boundingBox.height.toInt(),
        );

        // Apply a black & white (grayscale) filter to the cropped face
        img.grayscale(croppedImage);

        img.compositeImage(
          decodedImage,
          croppedImage,
          dstX: boundingBox.topLeft.dx.toInt(),
          dstY: boundingBox.topLeft.dy.toInt(),
        );
      }

      return Uint8List.fromList(img.encodeJpg(decodedImage));
    });

    Future.delayed(const Duration(milliseconds: 300));
    processingText.value = "Done.";
    Future.delayed(const Duration(milliseconds: 200));

    // Hide the processing screen.
    navigator.pop();

    pushFaceResultScreen(
      navigator,
      image.name,
      imageInBytes,
      modifiedImageInBytes,
    );

    return null;
  }
}

Future<List<Face>> _detectFacesInBackground(String imagePath) async {
  final inputImage = InputImage.fromFilePath(imagePath);

  final options = FaceDetectorOptions(
    performanceMode: FaceDetectorMode.accurate,
  );

  final faceDetector = FaceDetector(options: options);
  return faceDetector.processImage(inputImage);
}
