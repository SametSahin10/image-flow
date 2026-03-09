import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class ProcessedImageDataSource {
  final Database db;

  const ProcessedImageDataSource({required this.db});

  Future<List<ProcessedImageModel>> getAll();

  Future<ProcessedImageModel> insertOne(ProcessedImageDto dto);

  Future<int> deleteOne(int id);
}
