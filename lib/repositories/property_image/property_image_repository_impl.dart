import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/property_image.dart';
import 'property_image_repository.dart';

class PropertyimageRepositoryImpl implements PropertyimageRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'property_image.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE property_image (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at INTEGER,
        updated_at INTEGER,
        image_url TEXT,
        is_primary INTEGER,
        property_id INTEGER
      )
    ''');
  }

  @override
  Future<List<Propertyimage>> getAll() async {
    final db = await database;
    final maps = await db.query('property_image');
    return maps.map((map) => Propertyimage.fromMap(map)).toList();
  }

  @override
  Future<List<Propertyimage>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'property_image',
      where: 'image_url LIKE ?',
      whereArgs: ['%$query%'],
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Propertyimage.fromMap(map)).toList();
  }

  @override
  Future<List<Propertyimage>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'property_image',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Propertyimage.fromMap(map)).toList();
  }

  @override
  Future<Propertyimage?> getById(int id) async {
    final db = await database;
    final maps = await db.query('property_image', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Propertyimage.fromMap(maps.first);
  }

  @override
  Future<Propertyimage> create(Propertyimage entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('property_image', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<Propertyimage> update(Propertyimage entity) async {
    final db = await database;
    await db.update('property_image', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('property_image', where: 'id = ?', whereArgs: [id]);
  }
}
