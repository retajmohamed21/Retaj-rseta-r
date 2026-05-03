.class ArticleModel {
  final String id;
  final String title;
  final String imageUrl;
  final String category;
  final String publishedAt;
  final bool isBookmarked;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.publishedAt,
    this.isBookmarked = false,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      publishedAt: json['publishedAt'] as String,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
    );
  }

  ArticleModel copyWith({bool? isBookmarked}) {
    return ArticleModel(
      id: id,
      title: title,
      imageUrl: imageUrl,
      category: category,
      publishedAt: publishedAt,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
