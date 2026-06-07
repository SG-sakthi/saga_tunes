class ApiSongs {
  final String id;
  final String title;
  final String artist;
  final String image;
  final String url;

  ApiSongs({
    required this.id,
    required this.title,
    required this.artist,
    required this.image,
    required this.url,
  });

  factory ApiSongs.fromJson(Map<String, dynamic> json) {

    return ApiSongs(
      id: json['id'].toString(),
      title: json['name'] ?? '',
      artist: ((json['artists']?['primary'] as List?) ?? [])
          .take(2)
          .map((e) => e['name'])
          .join(', '),
      image: json['image'].last['url'],
      url: json['url'] ?? '',
    );
  }
}