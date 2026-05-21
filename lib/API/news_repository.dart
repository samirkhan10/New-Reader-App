import '../article_model.dart';
import 'news_remote_source.dart';

class NewsRepository {
  final NewsRemoteSource remoteSource;

  NewsRepository(this.remoteSource);

  Future<List<ArticleModel>> getNews({
    required String category,
    required int page,
  }) {
    return remoteSource.getNews(
      category: category,
      page: page,
    );
  }
}