import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_api/model/news.dart';

class NewsApi {
  static Future<List<News>> fetchnews() async {
    print('fetch news called');
    const url =
        'https://newsapi.org/v2/everything?q=apple&from=2025-10-31&to=2025-10-31&sortBy=popularity&apiKey=c228e16a53fe4ce9af7ae8785234da47';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final body = response.body;
    final json = jsonDecode(body);
    final results = json['articles'] as List<dynamic>;
    final news = results.map((e) {
      return News.fromMap(e);
    }).toList();
    return news;
  }
}
