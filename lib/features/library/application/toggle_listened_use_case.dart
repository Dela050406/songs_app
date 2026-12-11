import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/library/domain/library_repository.dart';

class ToggleListenedUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<void> execute(Song song) async {
    final List<Song> songs = await repository.getSongs();
    songs.any((item) => item.id == song.id)
        ? await repository.removeSong(song.id)
        : await repository.addSong(song);
  }
}
