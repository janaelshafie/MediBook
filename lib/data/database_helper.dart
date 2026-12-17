import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';

Future<Database> openMediBookDatabase(DatabaseFactory factory, String? path) async {
  String dbPath;
  if (path != null) {
    dbPath = path;
  } else {
    dbPath = join(await factory.getDatabasesPath(), 'medibook.db');
  }

  return factory.openDatabase(
    dbPath,
    options: OpenDatabaseOptions(
      version: 1,
      onCreate: (db, version) {
        return db.execute( '''
          CREATE TABLE appointments(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          doctorId INTEGER,
          doctorName TEXT,
          patientName TEXT,
          phone TEXT,
          date TEXT,
          time TEXT,
          userEmail TEXT)''');
      }
    )
  );
}