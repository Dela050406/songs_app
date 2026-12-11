class Song {
  final int id;
  final String title;
  final String artist;
  final String image;
  final String album;
  final String genre;
  final int year;
  final int seconds;

  /// Date when it was marked (null if it is not in the library)
  final String? listenedAt;

  const new({
    required this.id,
    required this.title,
    required this.artist,
    required this.image,
    required this.album,
    required this.genre,
    required this.year,
    required this.seconds,
    this.listenedAt,
  });
}
