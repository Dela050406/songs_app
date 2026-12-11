import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/home/domain/song_repository.dart';
import 'package:songs_app/features/home/infrastructure/remote/song_api.dart';

class SongRepositoryImpl implements SongRepository {
  final SongApi api;

  const new({required this.api});

  @override
  Future<List<Song>> getSongs() async {
    final dtos = await api.getSongs();

    return dtos
        .map(
          (dto) => Song(
            id: dto.id,
            title: dto.title,
            artist: dto.artist,
            image: dto.image,
            album: dto.album,
            genre: dto.genre,
            year: dto.year,
            seconds: dto.seconds,
          ),
        )
        .toList();
  }
}
