import 'package:songs_app/features/home/application/get_songs_use_case.dart';
import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/library/application/get_library_use_case.dart';
import 'package:songs_app/features/library/application/toggle_listened_use_case.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetSongsUseCase getSongs;
  final GetLibraryUseCase getLibrary;
  final ToggleListenedUseCase toggleListenedSong;

  new({
    required this.getSongs,
    required this.getLibrary,
    required this.toggleListenedSong,
  }) {
    loadSongs();
  }

  List<Song> songs = [];
  List<Song> library = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadSongs() async {
    isLoading = true;
    notifyListeners();

    // The library is local, so it loads even without internet
    library = await getLibrary.execute();

    try {
      songs = await getSongs.execute();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Could not load the songs';
    }

    isLoading = false;
    notifyListeners();
  }

  /// Returns the saved song, or null if it has not been read
  Song? findInLibrary(int id) {
    return library.where((song) => song.id == id).firstOrNull;
  }

  Future<void> toggleListened(Song song) async {
    await toggleListenedSong.execute(song);
    library = await getLibrary.execute();
    notifyListeners();
  }
}
