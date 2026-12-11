import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/home/presentation/song_card.dart';
import 'package:songs_app/features/home/presentation/song_detail_page.dart';
import 'package:songs_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }

        return ListView.builder(
          itemCount: viewModel.songs.length,
          itemBuilder: (context, index) {
            Song song = viewModel.songs[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SongDetailPage(song: song, viewModel: viewModel),
                ),
              ),
              child: SongCard(song: song),
            );
          },
        );
      },
    );
  }
}
