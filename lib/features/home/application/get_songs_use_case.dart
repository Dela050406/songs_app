import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/home/domain/song_repository.dart';

class GetSongsUseCase {
  final SongRepository repository;

  const new({required this.repository});

  Future<List<Song>> execute() async {
    return await repository.getSongs();
  }
}
