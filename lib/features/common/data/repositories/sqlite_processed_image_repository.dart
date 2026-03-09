import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';
import 'package:codeway_image_processing/features/common/domain/repositories/processed_image_repository.dart';

class SqliteProcessedImageRepository extends ProcessedImageRepository {
  const SqliteProcessedImageRepository({required super.dataSource});

  @override
  Future<List<ProcessedImageModel>> getAll() => dataSource.getAll();

  @override
  Future<ProcessedImageModel> insertOne(ProcessedImageDto dto) {
    return dataSource.insertOne(dto);
  }

  @override
  Future<int> deleteOne(int id) => dataSource.deleteOne(id);
}
