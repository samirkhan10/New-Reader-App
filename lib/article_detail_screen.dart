import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import 'article_model.dart';
import 'Bookmarks/bookmark_service.dart';

class ArticleDetailScreen
    extends StatefulWidget {
  final ArticleModel article;

  const ArticleDetailScreen({
    super.key,
    required this.article,
  });

  @override
  State<ArticleDetailScreen>
  createState() =>
      _ArticleDetailScreenState();
}

class _ArticleDetailScreenState
    extends State<
        ArticleDetailScreen> {
  final bookmarkService =
  BookmarkService();

  bool isSaved = false;

  final primaryColor =
  const Color(0xff6C63FF);

  @override
  void initState() {
    super.initState();
    checkBookmark();
  }

  Future<void> checkBookmark()
  async {
    final saved =
    await bookmarkService
        .isBookmarked(
      widget.article.title,
    );

    setState(() {
      isSaved = saved;
    });
  }

  String cleanContent(
      String text) {
    text = text.replaceAll(
      RegExp(r'<[^>]*>'),
      '',
    );

    text = text.replaceAll(
      RegExp(r'\[\+\d+ chars\]'),
      '',
    );

    return text;
  }

  @override
  Widget build(BuildContext context) {
    final article =
        widget.article;

    final description =
    cleanContent(
      article.description,
    );

    final content = cleanContent(
      article.content,
    );

    final finalContent = '''

$description

$content

$description

$content

Source: ${article.source}

Published At: ${article.publishedAt}

$description
''';

    final readTime =
    (finalContent.length / 200)
        .ceil();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor:
            Colors.white,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(
                    context);
              },
              icon: Icon(
                Icons.arrow_back,
                color:
                primaryColor,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () async {
                  if (isSaved) {
                    await bookmarkService
                        .removeArticle(
                      article.title,
                    );
                  } else {
                    await bookmarkService
                        .saveArticle(
                      article,
                    );
                  }

                  setState(() {
                    isSaved = !isSaved;
                  });
                },
                icon: Icon(
                  isSaved
                      ? Icons.bookmark
                      : Icons
                      .bookmark_border,
                  color:
                  primaryColor,
                ),
              ),
              IconButton(
                onPressed: () {
                  Share.share(
                    article.url,
                  );
                },
                icon: Icon(
                  Icons.share,
                  color:
                  primaryColor,
                ),
              ),
            ],
            flexibleSpace:
            FlexibleSpaceBar(
              background:
              CachedNetworkImage(
                imageUrl:
                article.imageUrl,
                fit: BoxFit.cover,
                errorWidget:
                    (_, __, ___) {
                  return Container(
                    color:
                    Colors.grey
                        .shade300,
                    child: const Icon(
                      Icons
                          .image_not_supported,
                      size: 50,
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding:
              const EdgeInsets.all(
                  20),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    article.title,
                    style:
                    const TextStyle(
                      fontSize: 32,
                      fontWeight:
                      FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(
                      height: 14),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 18,
                        color:
                        primaryColor,
                      ),
                      const SizedBox(
                          width: 6),
                      Text(
                        '$readTime min read',
                        style:
                        TextStyle(
                          color:
                          primaryColor,
                          fontSize: 15,
                          fontWeight:
                          FontWeight
                              .w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                      height: 30),
                  Text(
                    finalContent,
                    style:
                    const TextStyle(
                      fontSize: 19,
                      height: 2,
                      letterSpacing:
                      0.3,
                    ),
                  ),
                  const SizedBox(
                      height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}