import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/home/presentation/song_card.dart';
import 'package:songs_app/features/home/presentation/song_detail_page.dart';
import 'package:songs_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const new({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.library.isEmpty) {
          return Center(child: Text('Your library is empty'));
        }

        return ListView.builder(
          itemCount: viewModel.library.length,
          itemBuilder: (context, index) {
            Song song = viewModel.library[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SongDetailPage(song: song, viewModel: viewModel),
                ),
              ),
              child: SongCard(
                song: song,
                onDelete: () => viewModel.toggleListened(song),
              ),
            );
          },
        );
      },
    );
  }
}
