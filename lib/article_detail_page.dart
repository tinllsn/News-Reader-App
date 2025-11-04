import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'news_model.dart';

class ArticleDetailPage extends StatelessWidget {
  final NewsArticle article;

  const ArticleDetailPage({super.key, required this.article});

  Future<void> _launchURL(BuildContext context) async {
    final Uri url = Uri.parse(article.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the article')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.source)),
      body: Column(
        children: [
          Image.network(article.imageUrl, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(article.title,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(article.description),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => _launchURL(context),
            child: const Text('Read full article'),
          )
        ],
      ),
    );
  }
}
