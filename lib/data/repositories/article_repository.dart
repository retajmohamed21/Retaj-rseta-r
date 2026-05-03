import '../models/article_model.dart';

abstract class IArticleRepository {
  Future<List<ArticleModel>> getArticles();
}

class ArticleRepository implements IArticleRepository {
  static final List<ArticleModel> _mockArticles = [
    const ArticleModel(
      id: 'a1',
      title: 'The 25 Healthiest Fruits You Can Eat, According to a Nutritionist',
      imageUrl: 'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?w=400',
      category: 'Nutrition',
      publishedAt: '2 days ago',
    ),
    const ArticleModel(
      id: 'a2',
      title: 'How to Improve Your Mental Health During Stressful Times',
      imageUrl: 'https://images.unsplash.com/photo-1544027993-37dbfe43562a?w=400',
      category: 'Mental Health',
      publishedAt: '3 days ago',
    ),
    const ArticleModel(
      id: 'a3',
      title: '10 Simple Exercises You Can Do at Home Without Equipment',
      imageUrl: 'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=400',
      category: 'Fitness',
      publishedAt: '5 days ago',
    ),
  ];

  @override
  Future<List<ArticleModel>> getArticles() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockArticles;
  }
}
