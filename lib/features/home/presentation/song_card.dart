import 'package:songs_app/features/home/domain/song.dart';
import 'package:flutter/material.dart';

class SongCard extends StatelessWidget {
  const new({super.key, required this.song, this.onDelete});
  final Song song;

  /// Only the library sends it, to show the delete button
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Hero(
                tag: song.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    song.image,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (onDelete != null)
                Align(
                  alignment: AlignmentGeometry.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton.filledTonal(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(song.title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(song.artist),
                Text('${song.year}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
