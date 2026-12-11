import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/library/domain/library_repository.dart';

class GetLibraryUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<List<Song>> execute() {
    return repository.getSongs();
  }
}
