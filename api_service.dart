import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article.dart';

class ApiService {
  final String apiUrl =
      'https://jsonplaceholder.typicode.com/posts';

  Future<List<NewsArticle>> fetchNewsArticles() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => NewsArticle.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load news articles');
    }
  }
}
