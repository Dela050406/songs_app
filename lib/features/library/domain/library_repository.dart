import 'package:songs_app/features/home/domain/song.dart';

abstract class LibraryRepository {
  Future<List<Song>> getSongs();
  Future<void> addSong(Song song);
  Future<void> removeSong(int id);
}
