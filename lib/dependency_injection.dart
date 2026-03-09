import 'package:codeway_image_processing/features/common/data/data_sources/sqlite_processed_image_data_source.dart';
import 'package:codeway_image_processing/features/common/data/data_sources/sqlite_db_service.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/add_processed_image_use_case.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/delete_processed_image_use_case.dart';
import 'package:codeway_image_processing/features/common/domain/use_cases/get_all_processed_images_use_case.dart';
import 'package:codeway_image_processing/features/common/data/repositories/sqlite_processed_image_repository.dart';
import 'package:get_x/get.dart';

Future<void> setUpDependencyInjection() async {
  final sqliteDbService = SqliteDbService();
  await Get.put(sqliteDbService).init();

  final sqliteProcessedImageDataSource = SqliteProcessedImageDataSource(
    db: sqliteDbService.db,
  );

  Get.put(sqliteProcessedImageDataSource);

  final processedImageRepository = SqliteProcessedImageRepository(
    dataSource: sqliteProcessedImageDataSource,
  );

  Get.put(processedImageRepository);

  final getAllProcessedImagesUseCase = GetAllProcessedImagesUseCase(
    repository: processedImageRepository,
  );

  final addProcessedImageUseCase = AddProcessedImageUseCase(
    repository: processedImageRepository,
  );

  final deleteProcessedImageUseCase = DeleteProcessedImageUseCase(
    repository: processedImageRepository,
  );

  Get.put(getAllProcessedImagesUseCase);
  Get.put(addProcessedImageUseCase);
  Get.put(deleteProcessedImageUseCase);
}
