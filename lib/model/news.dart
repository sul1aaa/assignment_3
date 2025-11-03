import 'package:news_api/model/source.dart';

class News {
  final String author;
  final String title;
  final String description;
  final String url;
  final String? urlToImage;
  final String publishedAt;
  final String content;
  final Source source;

  News({
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
    required this.source,
  });

  factory News.fromMap(Map<String, dynamic> e) {
    final source = Source.fromMap(e['source']);

    return News(
      author: e['author'],
      title: e['title'],
      description: e['description'],
      url: e['url'],
      urlToImage: e['urlToImage'],
      publishedAt: e['publishedAt'],
      content: e['content'],
      source: source,
    );
  }
}
