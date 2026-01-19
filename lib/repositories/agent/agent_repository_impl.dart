import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/agent.dart';
import 'agent_repository.dart';

class AgentRepositoryImpl implements AgentRepository {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'agent.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE agent (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at INTEGER,
        updated_at INTEGER,
        user_id INTEGER,
        first_name TEXT,
        last_name TEXT,
        contact1 TEXT NOT NULL,
        contact2 TEXT,
        id_image TEXT,
        bio TEXT
      )
    ''');
  }

  @override
  Future<List<Agent>> getAll() async {
    final db = await database;
    final maps = await db.query('agent');
    return maps.map((map) => Agent.fromMap(map)).toList();
  }

  @override
  Future<List<Agent>> searchPaginated(String query, int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'agent',
      where: 'first_name LIKE ? OR last_name LIKE ? OR contact1 LIKE ? OR contact2 LIKE ? OR id_image LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%', '%$query%', '%$query%'],
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Agent.fromMap(map)).toList();
  }

  @override
  Future<List<Agent>> getPaginated(int limit, int offset) async {
    final db = await database;
    final maps = await db.query(
      'agent',
      limit: limit,
      offset: offset,
    );
    return maps.map((map) => Agent.fromMap(map)).toList();
  }

  @override
  Future<Agent?> getById(int id) async {
    final db = await database;
    final maps = await db.query('agent', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Agent.fromMap(maps.first);
  }

  @override
  Future<Agent> create(Agent entity) async {
    final db = await database;
    final data = Map<String, dynamic>.from(entity.toMap());
    if (data['id'] == 0) {
      data.remove('id');
    }
    final id = await db.insert('agent', data);
    return entity.copyWith(id: id);
  }

  @override
  Future<Agent> update(Agent entity) async {
    final db = await database;
    await db.update('agent', entity.toMap(), where: 'id = ?', whereArgs: [entity.id]);
    return entity;
  }

  @override
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('agent', where: 'id = ?', whereArgs: [id]);
  }
}
