import 'package:codeway_image_processing/features/common/data/data_sources/processed_image_data_source.dart';
import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';

abstract class ProcessedImageRepository {
  final ProcessedImageDataSource dataSource;

  const ProcessedImageRepository({required this.dataSource});

  Future<List<ProcessedImageModel>> getAll();

  Future<ProcessedImageModel> insertOne(ProcessedImageDto dto);

  Future<int> deleteOne(int id);
}
