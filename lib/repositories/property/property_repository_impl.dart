import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/property.dart';
import 'property_repository.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'property.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE property (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at INTEGER,
        updated_at INTEGER,
        title TEXT,
        description TEXT,
        price REAL,
        beds INTEGER,
        bath INTEGER,
        listing_type TEXT,
        featured INTEGER,
        area_sqft REAL,
        agent_id INTEGER
      )
    ''');
  }

  @override
  Future<List<Property>> getAll() async {
    final db = await database;
    final maps = await db.query('property');
    return maps.map((map) => Property.fromMap(map)).toList();
  }

  @override
  Future<List<Property>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'property',
      where: 'title LIKE ?',
      whereArgs: ['%$query%'],
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Property.fromMap(map)).toList();
  }

  @override
  Future<List<Property>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'property',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Property.fromMap(map)).toList();
  }

  @override
  Future<Property?> getById(int id) async {
    final db = await database;
    final maps = await db.query('property', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Property.fromMap(maps.first);
  }

  @override
  Future<Property> create(Property entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('property', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<Property> update(Property entity) async {
    final db = await database;
    await db.update('property', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('property', where: 'id = ?', whereArgs: [id]);
  }
}
