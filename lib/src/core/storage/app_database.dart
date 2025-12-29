import 'package:mysivi_ai/src/data/models/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabaseHelper {
  static final AppDatabaseHelper _instance = AppDatabaseHelper._private();

  static Database? _database;

  AppDatabaseHelper._private();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _init();
    return _database!;
  }

  factory AppDatabaseHelper() => _instance;

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'app_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
      id INTEGER PRIMARY KEY AUTOINCREMENT, 
      name TEXT NOT NULL, 
      isOnline INTEGER NOT NULL, 
      lastMessage TEXT NOT NULL, 
      lastSeen TEXT NOT NULL,
      uncount INTEGER NOT NULL
      )
      ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}

  Future<void> insert(
    String name,
    bool isOnline,
    String lastMessage,
    DateTime lastSeen,
    int uncount,
  ) async {
    final db = await database;

    final data = {
      'name': name,
      'isOnline': isOnline ? 1 : 0,
      'lastMessage': lastMessage,
      'lastSeen': lastSeen.toIso8601String(),
      'uncount': uncount,
    };

    await db.insert("users", data);
  }

  Future<void> updateOnlineStatus(String name, bool isOnline) async {
    final db = await database;

    await db.update(
      "users",
      {"isOnline": isOnline ? 1 : 0},
      where: 'name = ?',
      whereArgs: [name],
    );
  }

  Future<List<UserModel>> getUsers() async {
    final db = await database;
    final List<Map<String, dynamic>> usersMap = await db.query("users");

    return usersMap.map(
          (value) => UserModel(
            name: value['name'],
            isOnline: value['isOnline'] == 1,
            lastMessage: value['lastMessage'],
            lastSeen: DateTime.parse(value['lastSeen']),
            uncount: value['uncount'],
          ),
        )
        .toList();
  }

  Future<void> delete(String name) async {
    final db = await database;
    await db.delete("users", where: 'name = ?', whereArgs: [name]);
  }


  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
