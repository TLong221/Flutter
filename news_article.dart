class NewsArticle {
  final String title;
  final String shortDescription;
  final String fullContent;
  final String thumbnailUrl;
  final String articleUrl; // Link bài viết gốc

  NewsArticle({
    required this.title,
    required this.shortDescription,
    required this.fullContent,
    required this.thumbnailUrl,
    required this.articleUrl,
  });

  // Factory constructor để parse từ JSON
  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    // Tùy chỉnh theo cấu trúc API của bạn
    return NewsArticle(
      title: json['title'] ?? 'No Title',
      shortDescription: json['description'] ?? 'No description',
      fullContent: json['content'] ?? 'No content',
      thumbnailUrl: json['urlToImage'] ?? '',
      articleUrl: json['url'] ?? '',
    );
  }
}