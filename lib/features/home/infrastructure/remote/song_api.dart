import 'dart:convert';
import 'dart:io';

import 'package:songs_app/features/home/infrastructure/remote/song_dto.dart';
import 'package:http/http.dart' as http;

class SongApi {
  final String url =
      'https://itunes.apple.com/search?term=rock&entity=song&limit=25';

  Future<List<SongDto>> getSongs() async {
    final http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == HttpStatus.ok) {
      final List jsons = jsonDecode(response.body)['results'];
      return jsons.map((json) => SongDto.fromJson(json)).toList();
    }

    throw Exception('Failed to load songs');
  }
}
