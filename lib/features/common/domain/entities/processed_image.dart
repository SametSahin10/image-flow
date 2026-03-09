import 'package:codeway_image_processing/enums.dart';

class ProcessedImage {
  final int id;
  final String localPath;
  final String thumbnailPath;
  final ProcessingType processingType;
  final DateTime createdAt;

  const ProcessedImage({
    required this.id,
    required this.localPath,
    required this.thumbnailPath,
    required this.processingType,
    required this.createdAt,
  });
}
