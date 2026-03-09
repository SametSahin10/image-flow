import 'package:codeway_image_processing/features/common/data/data_sources/db_constants.dart';
import 'package:get_x/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class SqliteDbService extends GetxService {
  late final Database db;

  Future<Database> init() async {
    final databasesPath = await getDatabasesPath();
    final imageFlowDbPath = p.join(databasesPath, dbName);

    db = await openDatabase(
      imageFlowDbPath,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $tableProcessedImages (
              $columnId integer primary key autoincrement,
              $columnLocalPath text not null,
              $columnThumbnailPath text not null,
              $columnProcessingType text not null,
              $columnCreatedAt integer not null
            );
        ''');
      },
    );

    return db;
  }
}
