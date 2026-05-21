import 'dart:async';

import 'package:flutter/material.dart';

import '../API/news_remote_source.dart';
import '../article_detail_screen.dart';
import '../article_model.dart';
import '../API/news_card.dart';

class SearchScreen
    extends StatefulWidget {
  const SearchScreen({
    super.key,
  });

  @override
  State<SearchScreen>
  createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {
  final source = NewsRemoteSource();

  final controller =
  TextEditingController();

  Timer? debounce;

  List<ArticleModel> results =
  [];

  bool loading = false;

  Future<void> onSearch(
      String value,
      ) async {
    if (debounce?.isActive ??
        false) {
      debounce?.cancel();
    }

    debounce = Timer(
      const Duration(
          milliseconds: 300),
          () async {
        if (value.trim().length <
            2) {
          setState(() {
            results = [];
          });

          return;
        }

        setState(() {
          loading = true;
        });

        try {
          final data =
          await source.searchNews(
            value,
          );

          setState(() {
            results = data;
          });
        } catch (e) {
          debugPrint(
            e.toString(),
          );
        }

        setState(() {
          loading = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller,
          onChanged: onSearch,
          decoration:
          const InputDecoration(
            hintText:
            'Search news...',
            border:
            InputBorder.none,
          ),
        ),
      ),
      body: loading
          ? const Center(
        child:
        CircularProgressIndicator(),
      )
          : results.isEmpty
          ? const Center(
        child: Text(
          'Search Anything',
        ),
      )
          : ListView.builder(
        itemCount:
        results.length,
        itemBuilder:
            (context, index) {
          final article =
          results[index];

          return NewsCard(
            article:
            article,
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
      ),
    );
  }
}