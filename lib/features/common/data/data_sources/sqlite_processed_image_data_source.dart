import 'package:codeway_image_processing/features/common/data/data_sources/processed_image_data_source.dart';
import 'package:codeway_image_processing/features/common/data/data_sources/db_constants.dart';
import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';

class SqliteProcessedImageDataSource extends ProcessedImageDataSource {
  const SqliteProcessedImageDataSource({required super.db});

  @override
  Future<List<ProcessedImageModel>> getAll() async {
    final results = await db.rawQuery("SELECT * FROM $tableProcessedImages");

    return results
        .map((result) => ProcessedImageModel.fromMap(result))
        .toList();
  }

  @override
  Future<ProcessedImageModel> insertOne(ProcessedImageDto dto) async {
    final id = await db.insert(tableProcessedImages, dto.toMap());

    return ProcessedImageModel(
      id: id,
      localPath: dto.localPath,
      thumbnailPath: dto.thumbnailPath,
      processingType: dto.processingType,
      createdAt: dto.createdAt,
    );
  }

  @override
  Future<int> deleteOne(int id) async {
    return db.delete(tableProcessedImages, where: "$columnId = $id");
  }
}
