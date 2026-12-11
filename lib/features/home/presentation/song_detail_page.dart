import 'package:songs_app/features/home/domain/song.dart';
import 'package:songs_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class SongDetailPage extends StatelessWidget {
  const new({super.key, required this.song, required this.viewModel});
  final Song song;
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: song.id,
                child: Image.network(
                  song.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                song.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('Artist: ${song.artist}'),
              Text('Album: ${song.album}'),
              Text('Genre: ${song.genre}'),
              Text('Year: ${song.year}'),
              Text('Duration (s): ${song.seconds}'),
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) {
                  final Song? saved = viewModel.findInLibrary(song.id);

                  return Column(
                    spacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () => viewModel.toggleListened(song),
                        icon: Icon(
                          saved != null
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                        ),
                        label: Text(
                          saved != null
                              ? 'Listened (unmark)'
                              : 'Mark as listened',
                        ),
                      ),
                      if (saved != null)
                        Text(
                          'Listened on ${saved.listenedAt!.split('T').first}',
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
