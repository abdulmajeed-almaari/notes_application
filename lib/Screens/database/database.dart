import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper  {
static Database? _database;
static Future<Database> get database async{
  if(_database !=null){
    return _database!;
  }
  _database=await initDatabase();
  return _database!;
}
static Future<Database> initDatabase()async{
  String path=join(
    await getDatabasesPath(),
    'notes.db'
  );
  return openDatabase(
    path,
    version: 2,
    onUpgrade: (db, oldVersion, newVersion) async {
  await db.execute(
    "ALTER TABLE notes ADD COLUMN date TEXT NOT NULL DEFAULT ''"
  );
},
    onCreate: (db, version)async {
     await db.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            conect TEXT NOT NULL,
            date TEXT NOT NULL
          )
        ''');
    },
    );
}
//اضافة
 static Future<int> insertnotes(Map<String,dynamic>note)async{
  final db=await database;
  return await db.insert(
    "notes", 
    note);
 }
 //جلب
 static Future<List<Map<String,dynamic>>> getnote()async{
  final db=await database;
  return await db.query("notes");

 }
 //حذف
 static Future<int>deletNote(int id)async{
  final db=await database;
  return await db.delete(
    'notes',
    where: 'id=?',
    whereArgs: [id]
  );
 }
 //تعديل
 static Future<int>updatenotes(int id,Map<String,dynamic>note)async{
  final db=await database;
  return await db.update(
    'notes',
     note,
     where: 'id=?',
     whereArgs: [id]
     
     );
 }
}