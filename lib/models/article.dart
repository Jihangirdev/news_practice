class Article {
  final String title;
  final String? author;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String sourceName;

  Article({
    required this.title,
    this.author,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      author: json['author'],
      description: json['description'] ?? 'No description available.',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      sourceName: json['source']['name'] ?? 'Unknown Source',
    );
  }
}