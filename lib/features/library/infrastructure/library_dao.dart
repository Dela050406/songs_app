import 'package:songs_app/core/app_database.dart';
import 'package:songs_app/features/home/domain/song.dart';
import 'package:sqflite/sqflite.dart';

class LibraryDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<Song>> getSongs() async {
    final Database database = await appDatabase.database;
    final maps = await database.query('library');

    return maps
        .map(
          (map) => Song(
            id: map['id'] as int,
            title: map['title'] as String,
            artist: map['artist'] as String,
            image: map['image'] as String,
            album: map['album'] as String,
            genre: map['genre'] as String,
            year: map['year'] as int,
            seconds: map['seconds'] as int,
            listenedAt: map['listened_at'] as String,
          ),
        )
        .toList();
  }

  Future<void> addSong(Song song) async {
    final Database database = await appDatabase.database;
    await database.insert('library', {
      'id': song.id,
      'title': song.title,
      'artist': song.artist,
      'image': song.image,
      'album': song.album,
      'genre': song.genre,
      'year': song.year,
      'seconds': song.seconds,
      'listened_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeSong(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('library', where: 'id = ?', whereArgs: [id]);
  }
}
