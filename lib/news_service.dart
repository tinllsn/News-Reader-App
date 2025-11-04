import 'dart:convert';
import 'package:http/http.dart' as http;
import 'news_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
class NewsService {
  
  final String apiKey = dotenv.env['API_KEY'] ?? 'fallback_key'; // 👈 lấy tại newsapi.org
  final String baseUrl = dotenv.env['URL'] ?? 'fallback_url'; // 👈 lấy tại newsapi.org

  Future<List<NewsArticle>> fetchNews() async {
    final response = await http.get(Uri.parse('$baseUrl&apiKey=$apiKey'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];
      return articles.map((a) => NewsArticle.fromJson(a)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
