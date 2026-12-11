import 'package:songs_app/core/app_database.dart';
import 'package:songs_app/features/library/application/get_library_use_case.dart';
import 'package:songs_app/features/library/application/toggle_listened_use_case.dart';
import 'package:songs_app/features/library/domain/library_repository.dart';
import 'package:songs_app/features/library/infrastructure/library_dao.dart';
import 'package:songs_app/features/library/infrastructure/library_repository_impl.dart';
import 'package:songs_app/features/home/application/get_songs_use_case.dart';
import 'package:songs_app/features/home/domain/song_repository.dart';
import 'package:songs_app/features/home/infrastructure/song_repository_impl.dart';
import 'package:songs_app/features/home/infrastructure/remote/song_api.dart';
import 'package:songs_app/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<LibraryDao>(
    () => LibraryDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(dao: getIt<LibraryDao>()),
  );

  getIt.registerLazySingleton<GetLibraryUseCase>(
    () => GetLibraryUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<ToggleListenedUseCase>(
    () => ToggleListenedUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<SongApi>(() => SongApi());
  getIt.registerLazySingleton<SongRepository>(
    () => SongRepositoryImpl(api: getIt<SongApi>()),
  );
  getIt.registerLazySingleton<GetSongsUseCase>(
    () => GetSongsUseCase(repository: getIt<SongRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getSongs: getIt<GetSongsUseCase>(),
      getLibrary: getIt<GetLibraryUseCase>(),
      toggleListenedSong: getIt<ToggleListenedUseCase>(),
    ),
  );
}
