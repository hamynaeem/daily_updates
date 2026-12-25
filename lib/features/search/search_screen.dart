import 'package:flutter/material.dart';
import '../../core/models/news_article.dart';
import '../../core/widgets/article_card.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  String query = '';
  @override
  void dispose() { controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final results = demoArticles.where((a) => a.title.toLowerCase().contains(query.toLowerCase()) || a.category.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
            child: TextField(
              controller: controller,
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: 'Search news and topics',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    controller.clear();
                    setState(() => query = '');
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: results.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) => ArticleCard(
                article: results[i],
                onTap: () => context.push('/article/${results[i].id}'),
              ),
            ),
          ),
        ],
      ),  
    );  
  }
}
