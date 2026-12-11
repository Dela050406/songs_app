class SongDto {
  final int id;
  final String title;
  final String artist;
  final String image;
  final String album;
  final String genre;
  final int year;
  final int seconds;

  const new({
    required this.id,
    required this.title,
    required this.artist,
    required this.image,
    required this.album,
    required this.genre,
    required this.year,
    required this.seconds,
  });

  factory SongDto.fromJson(Map<String, dynamic> json) {
    return SongDto(
      id: json['trackId'],
      title: json['trackName'],
      artist: json['artistName'],
      image: (json['artworkUrl100'] as String).replaceAll('100x100', '600x600'),
      album: json['collectionName'] ?? '',
      genre: json['primaryGenreName'] ?? '',
      year: int.parse(json['releaseDate'].substring(0, 4)),
      seconds: (json['trackTimeMillis'] ?? 0) ~/ 1000,
    );
  }
}
