class Article {
  final String title;
  final String description;
  final String imageUrl;
  final String body;

  Article({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.body,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['body'] ?? '', // 👈 API của bạn đang là body
      imageUrl: 'https://picsum.photos/200', // demo ảnh
      body: json['body'] ?? '',
    );
  }
}