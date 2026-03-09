import 'package:codeway_image_processing/enums.dart';

class ProcessedImageDto  {
  final String localPath;
  final String thumbnailPath;
  final ProcessingType processingType;
  final DateTime createdAt;

  const ProcessedImageDto({
    required this.localPath,
    required this.thumbnailPath,
    required this.processingType,
    required this.createdAt,
  });

  Map<String, Object> toMap() {
    return <String, Object>{
      "local_path": localPath,
      "thumbnail_path": thumbnailPath,
      "processing_type": processingType == ProcessingType.face
          ? "face"
          : "document",
      "created_at": createdAt.millisecondsSinceEpoch,
    };
  }
}
