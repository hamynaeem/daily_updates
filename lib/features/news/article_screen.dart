import 'package:flutter/material.dart';
import '../../core/models/news_article.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.articleId});
  final String articleId;

  @override
  Widget build(BuildContext context) {
    final article = demoArticles.firstWhere((a) => a.id == articleId, orElse: () => demoArticles.first);
    return Scaffold(
      appBar: AppBar(
        title: Text(article.category),
        actions: [
          IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bookmark UI demo'))), icon: const Icon(Icons.bookmark_border)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text(article.category.toUpperCase(), style: const TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.w900, letterSpacing: 1)),
        const SizedBox(height: 10),
        Text(article.title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900, height: 1.15)),
        const SizedBox(height: 12),
        Text('${article.source}  ·  ${article.time}', style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
        const SizedBox(height: 18),
        ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.network(article.imageUrl, height: 220, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(height: 220, color: Colors.blueGrey.shade100, child: const Icon(Icons.image_not_supported, size: 48)))),
        const SizedBox(height: 22),
        const Text('IN BRIEF', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.w900, letterSpacing: 1)),
        const SizedBox(height: 8),
        Text(article.summary, style: const TextStyle(fontSize: 16, height: 1.65)),
        const SizedBox(height: 22),
        const Text('Full article content and publisher link will be provided by the connected licensed news source.', style: TextStyle(color: Colors.blueGrey, height: 1.5)),
      ]),
    );
  }
}
