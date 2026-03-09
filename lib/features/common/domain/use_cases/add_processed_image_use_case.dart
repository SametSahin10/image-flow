import 'package:codeway_image_processing/features/common/data/dtos/processed_image_dto.dart';
import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';
import 'package:codeway_image_processing/features/common/domain/repositories/processed_image_repository.dart';
import 'package:codeway_image_processing/features/common/use_case.dart';

class AddProcessedImageUseCase
    extends UseCase<ProcessedImageModel, ProcessedImageDto> {
  final ProcessedImageRepository repository;

  AddProcessedImageUseCase({required this.repository});

  @override
  Future<ProcessedImageModel> call(ProcessedImageDto dto) {
    return repository.insertOne(dto);
  }
}
