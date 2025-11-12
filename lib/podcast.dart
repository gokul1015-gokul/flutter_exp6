class Podcast {
  int? id;
  String song;
  String url;
  String author;

  Podcast({
    this.id,
    required this.song,
    required this.url,
    required this.author,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'song': song,
      'url': url,
      'author': author,
    };
  }

  factory Podcast.fromMap(Map<String, dynamic> map) {
    return Podcast(
      id: map['id'],
      song: map['song'],
      url: map['url'],
      author: map['author'],
    );
  }
}
