import 'package:codeway_image_processing/features/common/domain/repositories/processed_image_repository.dart';
import 'package:codeway_image_processing/features/common/use_case.dart';

class DeleteProcessedImageUseCase extends UseCase<int, int> {
  final ProcessedImageRepository repository;

  DeleteProcessedImageUseCase({required this.repository});

  @override
  Future<int> call(int id) => repository.deleteOne(id);
}
