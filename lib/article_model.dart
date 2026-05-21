class ArticleModel {
  final String title;
  final String description;
  final String imageUrl;
  final String content;
  final String source;
  final String publishedAt;
  final String url;

  ArticleModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.content,
    required this.source,
    required this.publishedAt,
    required this.url,
  });

  factory ArticleModel.fromJson(
      Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      description:
      json['description'] ?? '',
      imageUrl: json['urlToImage'] ??
          'https://picsum.photos/400/300',
      content: json['content'] ?? '',
      source:
      json['source']['name'] ?? '',
      publishedAt:
      json['publishedAt'] ?? '',
      url: json['url'] ?? '',
    );
  }
}