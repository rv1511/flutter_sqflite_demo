import 'dart:developer';
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const dbName = "myDatabase.db";
  static const dbVersion = 3;
  static const dbTable = "users";
  static const userId = "userId";
  static const firstName = "firstName";
  static const lastName = "lastName";
  static const email = "email";
  static const mobileNo = "mobileNo";
  static const password = "password";

// constructor
  static final DatabaseHelper instance = DatabaseHelper();

// database initialise

  static Database? _database;

  Future<Database?> get database async {
    _database ??= await initDB();
    return _database;
  }

  initDB() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, dbName);
    return await openDatabase(path, version: dbVersion, onCreate: onCreate);
  }

  Future onCreate(Database db, int version) async {
    log("✅ Creating table $dbTable");
    await db.execute('''
    CREATE TABLE $dbTable(
      $userId INTEGER PRIMARY KEY AUTOINCREMENT,
      $firstName TEXT NOT NULL,
      $lastName TEXT NOT NULL,
      $email TEXT NOT NULL,
      $mobileNo INTEGER NOT NULL,
      $password TEXT NOT NULL
    )
''');

  }

  insertRecord(Map<String, dynamic> row) async {
    Database? db = await instance.database;
    return await db?.insert(dbTable, row);
  }
  Future<List<Map<String,dynamic>>> fetchAll() async{
    Database? db = await instance.database;
    return await db!.query(dbTable);
  }
  Future<int> updateRecord(Map<String,dynamic> row)async{

    Database? db = await instance.database;
    int id = row[userId];
    return await db!.update(dbTable, row,where: '$userId=?', whereArgs: [id]);
  }

  Future<int> deleteRecord(int id)async{

    Database? db = await instance.database;
    return await db!.delete(dbTable,where: '$userId =?',whereArgs: [id]);
  }

}

// import 'dart:io';
// import 'package:path/path.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:sqflite/sqflite.dart';

// class DatabaseHelper {
//   static const _dbName = "myDatabase.db";
//   static const _dbVersion = 2; // bump version!
//   static const _dbTable = "myTable";
//   static const columnId = "id";
//   static const columnName = "name";

//   static final DatabaseHelper instance = DatabaseHelper();

//   static Database? _database;

//   Future<Database?> get database async {
//     _database ??= await _initDatabase();
//     return _database;
//   }

//   Future<Database> _initDatabase() async {
//     Directory documentsDirectory = await getApplicationDocumentsDirectory();
//     String path = join(documentsDirectory.path, _dbName);

//     return await openDatabase(
//       path,
//       version: _dbVersion,
//       onCreate: _onCreate,
//       onUpgrade: (db, oldVersion, newVersion) async {
//         print("⚠️ onUpgrade: dropping old table.");
//         await db.execute('DROP TABLE IF EXISTS $_dbTable');
//         await _onCreate(db, newVersion);
//       },
//     );
//   }

//   Future _onCreate(Database db, int version) async {
//     print("✅ onCreate: creating table $_dbTable...");
//     await db.execute('''
//       CREATE TABLE $_dbTable (
//         $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
//         $columnName TEXT NOT NULL
//       )
//     ''');
//   }

//   Future<int?> insert(String name) async {
//     final db = await database;
//     return await db?.insert(_dbTable, {columnName: name});
//   }

//   Future<List<Map<String, dynamic>>> fetchAll() async {
//     final db = await database;
//     return await db!.query(_dbTable);
//   }

//   /// Used to delete database during development to avoid "no such table" errors
//   static Future<void> resetDatabase() async {
//     Directory dir = await getApplicationDocumentsDirectory();
//     String path = join(dir.path, _dbName);
//     await deleteDatabase(path);
//     print("🧹 Database reset successfully.");
//   }
// }
