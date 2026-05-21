import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../article_model.dart';
import 'news_remote_source.dart';
import 'news_repository.dart';

final categoryProvider =
StateProvider<String>(
      (ref) => 'general',
);

final newsProvider = StateNotifierProvider<
    NewsNotifier,
    AsyncValue<List<ArticleModel>>>(
      (ref) {
    return NewsNotifier(
      NewsRepository(
        NewsRemoteSource(),
      ),
    )..fetchNews();
  },
);

class NewsNotifier
    extends StateNotifier<
        AsyncValue<List<ArticleModel>>> {
  final NewsRepository repository;

  NewsNotifier(this.repository)
      : super(
    const AsyncLoading(),
  );

  int page = 1;

  bool isLoadingMore = false;

  List<ArticleModel> allNews = [];

  Future<void> fetchNews({
    String category = 'general',
    bool refresh = false,
  }) async {
    try {
      if (refresh) {
        page = 1;

        state = const AsyncLoading();

        allNews = [];

        await Future.delayed(
          const Duration(
            milliseconds: 800,
          ),
        );
      }
      isLoadingMore = true;

      final news =
      await repository.getNews(
        category: category,
        page: page,
      );

      allNews = [
        ...allNews,
        ...news,
      ];

      state = AsyncData(allNews);

      page++;

      isLoadingMore = false;
    } catch (e, s) {
      state = AsyncError(e, s);
    }
  }
}