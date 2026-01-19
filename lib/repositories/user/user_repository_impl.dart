import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/user.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'user.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE user (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        email_verified_at INTEGER,
        password TEXT NOT NULL,
        remember_token TEXT,
        created_at INTEGER,
        updated_at INTEGER
      )
    ''');
  }

  @override
  Future<List<User>> getAll() async {
    final db = await database;
    final maps = await db.query('user');
    return maps.map((map) => User.fromMap(map)).toList();
  }

  @override
  Future<List<User>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'user',
      where: 'name LIKE ? OR email LIKE ? OR remember_token LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => User.fromMap(map)).toList();
  }

  @override
  Future<List<User>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'user',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => User.fromMap(map)).toList();
  }

  @override
  Future<User?> getById(int id) async {
    final db = await database;
    final maps = await db.query('user', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return User.fromMap(maps.first);
  }

  @override
  Future<User> create(User entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('user', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<User> update(User entity) async {
    final db = await database;
    await db.update('user', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('user', where: 'id = ?', whereArgs: [id]);
  }
}
