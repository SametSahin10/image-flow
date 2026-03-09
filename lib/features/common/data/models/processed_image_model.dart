import 'package:codeway_image_processing/enums.dart';
import 'package:codeway_image_processing/features/common/domain/entities/processed_image.dart';

class ProcessedImageModel extends ProcessedImage {
  const ProcessedImageModel({
    required super.id,
    required super.localPath,
    required super.thumbnailPath,
    required super.processingType,
    required super.createdAt,
  });

  factory ProcessedImageModel.fromMap(Map<String, Object?> map) {
    final createdAtAsInt = map["created_at"] as int;
    final createdAt = DateTime.fromMillisecondsSinceEpoch(createdAtAsInt);

    final processingType = _parseProcessingType(map);

    return ProcessedImageModel(
      id: map["_id"] as int,
      localPath: map["local_path"] as String,
      thumbnailPath: map["thumbnail_path"] as String,
      processingType: processingType,
      createdAt: createdAt,
    );
  }

  static ProcessingType _parseProcessingType(Map<String, Object?> map) {
    final processingTypeString = map["processing_type"] as String;

    switch (processingTypeString) {
      case "face":
        return ProcessingType.face;
      case "document":
        return ProcessingType.document;
      default:
        throw Exception("Unknown processing type");
    }
  }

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
