import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/appointment.dart';
import 'appointment_repository.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'appointment.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE appointment (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at INTEGER,
        updated_at INTEGER,
        user_id INTEGER,
        agent_id INTEGER,
        property_id INTEGER,
        message TEXT,
        status TEXT,
        scheduled_date INTEGER
      )
    ''');
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await database;
    final maps = await db.query('appointment');
    return maps.map((map) => Appointment.fromMap(map)).toList();
  }

  @override
  Future<List<Appointment>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    // No string fields to search, returning paginated list
    return getPaginated(limit, offset);
  }

  @override
  Future<List<Appointment>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'appointment',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Appointment.fromMap(map)).toList();
  }

  @override
  Future<Appointment?> getById(int id) async {
    final db = await database;
    final maps = await db.query('appointment', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Appointment.fromMap(maps.first);
  }

  @override
  Future<Appointment> create(Appointment entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('appointment', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<Appointment> update(Appointment entity) async {
    final db = await database;
    await db.update('appointment', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('appointment', where: 'id = ?', whereArgs: [id]);
  }
}
