import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/news_article.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.article, required this.onTap, this.compact = false});
  final NewsArticle article;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: article.imageUrl, width: compact ? 104 : 116, height: compact ? 88 : 104,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Container(width: compact ? 104 : 116, height: compact ? 88 : 104,
                color: const Color(0xFFE2E8F0), child: const Icon(Icons.newspaper, color: Color(0xFF64748B))),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(article.category.toUpperCase(), style: const TextStyle(fontSize: 10, color: Color(0xFF2563EB), fontWeight: FontWeight.w800)),
              if (article.isBreaking) ...[
                const SizedBox(width: 8),
                const Text('BREAKING', style: TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.w900)),
              ],
            ]),
            const SizedBox(height: 6),
            Text(article.title, maxLines: 3, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, height: 1.3, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${article.source}  ·  ${article.time}', maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
          ])),
        ]),
      ),
    );
  }
}
