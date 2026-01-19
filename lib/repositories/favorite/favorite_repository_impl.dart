import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/favorite.dart';
import 'favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'favorite.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorite (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at INTEGER,
        updated_at INTEGER,
        user_id INTEGER,
        property_id INTEGER
      )
    ''');
  }

  @override
  Future<List<Favorite>> getAll() async {
    final db = await database;
    final maps = await db.query('favorite');
    return maps.map((map) => Favorite.fromMap(map)).toList();
  }

  @override
  Future<List<Favorite>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    // No string fields to search, returning paginated list
    return getPaginated(limit, offset);
  }

  @override
  Future<List<Favorite>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'favorite',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Favorite.fromMap(map)).toList();
  }

  @override
  Future<Favorite?> getById(int id) async {
    final db = await database;
    final maps = await db.query('favorite', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Favorite.fromMap(maps.first);
  }

  @override
  Future<Favorite> create(Favorite entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('favorite', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<Favorite> update(Favorite entity) async {
    final db = await database;
    await db.update('favorite', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('favorite', where: 'id = ?', whereArgs: [id]);
  }
}
