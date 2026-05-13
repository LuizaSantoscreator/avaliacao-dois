import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/item_model.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  initDb() async {
    String path = join(await getDatabasesPath(), 'meu_app.db');
    return await openDatabase(path, version: 1, onCreate: (db, v) {
      return db.execute(
        "CREATE TABLE itens(id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT, descricao TEXT)"
      );
    });
  }

  Future<int> inserirItem(Item item) async {
    var dbClient = await db;
    return await dbClient.insert('itens', item.toMap());
  }
}