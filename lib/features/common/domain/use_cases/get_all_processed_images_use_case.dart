import 'package:codeway_image_processing/features/common/data/models/processed_image_model.dart';
import 'package:codeway_image_processing/features/common/domain/repositories/processed_image_repository.dart';
import 'package:codeway_image_processing/features/common/use_case.dart';

class GetAllProcessedImagesUseCase
    extends UseCase<List<ProcessedImageModel>, NoParams> {
  final ProcessedImageRepository repository;

  GetAllProcessedImagesUseCase({required this.repository});

  @override
  Future<List<ProcessedImageModel>> call(NoParams params) {
    return repository.getAll();
  }
}
