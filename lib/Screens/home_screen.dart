import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imz_project/shimmer_card.dart';

import '../API/news_provider.dart';
import '../article_detail_screen.dart';
import '../article_model.dart';
import '../API/news_card.dart';
import 'search_screen.dart';

class HomeScreen
    extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen>
  createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends ConsumerState<HomeScreen> {
  final categories = [
    'general',
    'business',
    'sports',
    'technology',
    'health',
  ];

  final scrollController =
  ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position
              .maxScrollExtent -
              300) {
        ref
            .read(newsProvider.notifier)
            .fetchNews(
          category: ref.read(
            categoryProvider,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final newsState =
    ref.watch(newsProvider);

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title:
          const Text('News Reader'),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const SearchScreen(),
                  ),
                );
              },
              icon: const Icon(
                Icons.search,
              ),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabs: categories
                .map(
                  (e) => Tab(
                text: e.toUpperCase(),
              ),
            )
                .toList(),
            onTap: (index) {
              ref
                  .read(categoryProvider
                  .notifier)
                  .state =
              categories[index];

              ref
                  .read(newsProvider
                  .notifier)
                  .fetchNews(
                category:
                categories[index],
                refresh: true,
              );
            },
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await ref
                .read(newsProvider
                .notifier)
                .fetchNews(
              category: ref.read(
                categoryProvider,
              ),
              refresh: true,
            );
          },
          child: newsState.when(
            data: (articles) {
              return ListView.builder(
                controller:
                scrollController,
                itemCount:
                articles.length,
                itemBuilder:
                    (context, index) {
                  final ArticleModel
                  article =
                  articles[index];

                  return NewsCard(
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
                  );
                },
              );
            },
            error: (e, s) {
              return Center(
                child:
                Text(e.toString()),
              );
            },
            loading: () {
              return ListView.builder(
                itemCount: 6,
                itemBuilder:
                    (_, __) =>
                const ShimmerCard(),
              );
            },
          ),
        ),
      ),
    );
  }
}