import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/models/news_article.dart';
import '../../core/widgets/article_card.dart';

class TrendingScreen extends StatelessWidget {
  const TrendingScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Trending now', style: TextStyle(fontWeight: FontWeight.w800))),
    body: ListView.separated(
      padding: const EdgeInsets.all(18), itemCount: demoArticles.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) => ArticleCard(article: demoArticles[i], onTap: () => context.push('/article/${demoArticles[i].id}')),
    ),
  );
}
