import 'package:hive/hive.dart';
import '../article_model.dart';

class BookmarkService {
  static const boxName =
      'bookmarks';

  Future<void> saveArticle(
      ArticleModel article,
      ) async {
    final box =
    await Hive.openBox(boxName);

    await box.put(article.title, {
      'title': article.title,
      'description':
      article.description,
      'imageUrl':
      article.imageUrl,
      'content': article.content,
      'source': article.source,
      'publishedAt':
      article.publishedAt,
      'url': article.url,
    });
  }

  Future<void> removeArticle(
      String title) async {
    final box =
    await Hive.openBox(boxName);

    await box.delete(title);
  }

  Future<List<ArticleModel>>
  getBookmarks() async {
    final box =
    await Hive.openBox(boxName);

    return box.values.map((e) {
      return ArticleModel(
        title: e['title'],
        description:
        e['description'],
        imageUrl: e['imageUrl'],
        content: e['content'],
        source: e['source'],
        publishedAt:
        e['publishedAt'],
        url: e['url'],
      );
    }).toList();
  }

  Future<bool> isBookmarked(
      String title) async {
    final box =
    await Hive.openBox(boxName);

    return box.containsKey(title);
  }
}