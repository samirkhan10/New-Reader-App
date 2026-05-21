import 'package:flutter/material.dart';

import '../article_detail_screen.dart';
import '../article_model.dart';
import 'bookmark_service.dart';
import '../API/news_card.dart';

class BookmarkScreen
    extends StatefulWidget {
  const BookmarkScreen({
    super.key,
  });

  @override
  State<BookmarkScreen>
  createState() =>
      _BookmarkScreenState();
}

class _BookmarkScreenState
    extends State<
        BookmarkScreen> {
  final bookmarkService =
  BookmarkService();

  List<ArticleModel> bookmarks =
  [];

  @override
  void initState() {
    super.initState();
    loadBookmarks();
  }

  Future<void> loadBookmarks()
  async {
    final data =
    await bookmarkService
        .getBookmarks();

    setState(() {
      bookmarks = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text('Bookmarks'),
      ),
      body: bookmarks.isEmpty
          ? const Center(
        child: Text(
          'No Bookmarks Yet',
        ),
      )
          : ListView.builder(
        itemCount:
        bookmarks.length,
        itemBuilder:
            (context, index) {
          final article =
          bookmarks[index];

          return Dismissible(
            key: Key(
              article.title,
            ),
            onDismissed:
                (_) async {
              await bookmarkService
                  .removeArticle(
                article.title,
              );

              loadBookmarks();
            },
            background:
            Container(
              color: Colors.red,
              alignment:
              Alignment
                  .centerRight,
              padding:
              const EdgeInsets
                  .only(
                  right: 20),
              child: const Icon(
                Icons.delete,
                color:
                Colors.white,
              ),
            ),
            child: NewsCard(
              article: article,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ArticleDetailScreen(
                          article:
                          article,
                        ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}