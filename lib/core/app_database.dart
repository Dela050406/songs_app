import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;
  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final path = join(await getDatabasesPath(), 'songs_app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          create table library (
            id integer primary key,
            title text,
            artist text,
            image text,
            album text,
            genre text,
            year integer,
            seconds integer,
            listened_at text
          )
        ''');
      },
    );
  }
}
