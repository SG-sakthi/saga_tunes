import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sagatunes/models/api_songs.dart';

class JioSaavnService {

  static Future<List<ApiSongs>> searchSongs(String query) async {
    final response = await http.get(
      Uri.parse(
        'https://saavn.sumit.co/api/search/songs?query=$query',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final songs = (data['data']['results'] as List)
          .map((song) => ApiSongs.fromJson(song))
          .toList();

      for (var song in songs) {
        if (song.id == "i-4OQoee") {
          print(
            "SEARCH API -> ID: ${song.id}, TITLE: ${song.title}",
          );
        }
      }

      return songs;
    }

    throw Exception('Failed to load songs');
  }
  static Future<Map<String, dynamic>> getSongDetails(
      String songId,
      ) async {

    final url = Uri.parse(
      'https://saavn.sumit.co/api/songs/$songId',
    );

    print("REQUEST URL: $url");

    final response = await http.get(url);

    print("STATUS CODE: ${response.statusCode}");
    print("BODY:");
    print(response.body);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("failed");
  }
}