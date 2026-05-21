import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../article_model.dart';

class NewsCard extends StatelessWidget {
  final ArticleModel article;
  final VoidCallback onTap;

  const NewsCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Theme.of(context).cardColor,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
              const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: CachedNetworkImage(
                imageUrl: article.imageUrl,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder:
                    (context, url) {
                  return Container(
                    height: 220,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child:
                      CircularProgressIndicator(),
                    ),
                  );
                },
                errorWidget: (
                    context,
                    url,
                    error,
                    ) {
                  return Container(
                    height: 220,
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(
                        Icons
                            .image_not_supported,
                        size: 50,
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding:
              const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    article.source,
                    style:
                    const TextStyle(
                      fontSize: 13,
                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    article.title,
                    style:
                    const TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    article.description,
                    maxLines: 2,
                    overflow:
                    TextOverflow
                        .ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}