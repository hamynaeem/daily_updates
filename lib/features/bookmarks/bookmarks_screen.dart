import 'package:flutter/material.dart';
import '../../core/models/news_article.dart';
import '../../core/widgets/article_card.dart';
import 'package:go_router/go_router.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Saved articles', style: TextStyle(fontWeight: FontWeight.w800))),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Your reading list', style: TextStyle(color: Colors.blueGrey)),
      const SizedBox(height: 14),
      ...demoArticles.take(2).map((a) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ArticleCard(article: a, onTap: () => context.push('/article/${a.id}')),
      )),
      const Text('Demo content only — connect local persistence to save real bookmarks.', style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
    ]),
  );
}
