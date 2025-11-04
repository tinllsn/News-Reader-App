class NewsArticle {
  final String title;
  final String description;
  final String url;
  final String imageUrl;
  final String source;

  NewsArticle({
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
    required this.source,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? 'No title',
      description: json['description'] ?? 'No description',
      url: json['url'] ?? '',
      imageUrl: json['urlToImage'] ??
          'https://via.placeholder.com/300x200.png?text=No+Image',
      source: json['source']['name'] ?? 'Unknown',
    );
  }
}
