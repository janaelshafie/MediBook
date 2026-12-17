import 'package:medibook/contract/services.dart';
import 'package:medibook/data/database_helper.dart';
import 'package:medibook/models/appointment.dart';
import 'package:medibook/variant.dart';
import 'package:sqflite/sqflite.dart';

class SqfliteAppointmentStore implements AppointmentStore{
  late DatabaseFactory _factory;
  String? _path;
  Database? _db;

  SqfliteAppointmentStore({DatabaseFactory? factory, String? path}) {
    if (factory != null) {
      _factory = factory;
    } else {
      _factory = databaseFactory;
    }
    _path = path;
  }

  Future<Database> _database() async {
    if (_db == null) {
      _db = await openMediBookDatabase(_factory, _path);
    }
    return _db!;
  }

  @override
  Future<int> insert(Appointment appointment) async{
    final db = await _database();

    final map = appointment.toMap();
    map.remove('id'); // we want to let sql choose the id because of autoincrement
    return db.insert("appointments", map);
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database();

    String order;
    if (sortNewestFirst) { // it will be true but will use if check anyways
      order = "DESC";
    } else {
      order = "ASC";
    }
    final rows = await db.query("appointments", orderBy: 'date $order, time $order');
    return rows.map((row) => Appointment.fromMap(row)).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database();

    await db.delete("appointments", where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    if (_db!= null) {
      await _db!.close();
      _db = null;
    }
  }
}