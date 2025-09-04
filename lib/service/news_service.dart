import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../model_class/news_model.dart';

class NewsService {
  final String apiKey = dotenv.env['NEWSAPI_API_KEY'] ?? "";

  Future<List<NewsArticle>> fetchNews(String query) async {
    final uri = Uri.https(
      'newsapi.org',
      '/v2/everything',
      {
        'q': query,
        'apiKey': apiKey,
        'language': 'en',
        'sortBy': 'publishedAt',
        'pageSize': '20',
      },
    );

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List articles = data['articles'];
      return articles.map((json) => NewsArticle.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load news");
    }
  }
}
