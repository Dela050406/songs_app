import 'package:songs_app/features/home/domain/song.dart';

abstract class SongRepository {
  Future<List<Song>> getSongs();
}
