import '../article_model.dart';
import 'api_constants.dart';
import 'dio_provider.dart';

class NewsRemoteSource {
  Future<List<ArticleModel>> getNews({
    required String category,
    required int page,
  }) async {
    final response =
    await DioProvider.dio.get(
      ApiConstants.topHeadlines,
      queryParameters: {
        'country': 'us',
        'category': category,
        'page': page,
        'pageSize': 20,
        'apiKey':
        ApiConstants.apiKey,
      },
    );

    final articles =
    response.data['articles']
    as List;

    return articles
        .map(
          (e) =>
          ArticleModel.fromJson(e),
    )
        .toList();
  }

  Future<List<ArticleModel>>
  searchNews(
      String query,
      ) async {
    final response =
    await DioProvider.dio.get(
      ApiConstants.everything,
      queryParameters: {
        'q': query,
        'pageSize': 20,
        'apiKey':
        ApiConstants.apiKey,
      },
    );

    final articles =
    response.data['articles']
    as List;

    return articles
        .map(
          (e) =>
          ArticleModel.fromJson(e),
    )
        .toList();
  }
}