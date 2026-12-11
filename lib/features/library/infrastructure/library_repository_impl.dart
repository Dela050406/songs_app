import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/library/domain/library_repository.dart';
import 'package:songs_app/features/library/infrastructure/library_dao.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final LibraryDao dao;

  const new({required this.dao});

  @override
  Future<List<Song>> getSongs() {
    return dao.getSongs();
  }

  @override
  Future<void> addSong(Song song) {
    return dao.addSong(song);
  }

  @override
  Future<void> removeSong(int id) {
    return dao.removeSong(id);
  }
}
