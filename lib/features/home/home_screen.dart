import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/models/news_article.dart';
import '../../core/widgets/article_card.dart';
import '../../core/widgets/section_title.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: CustomScrollView(slivers: [
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
            sliver: SliverToBoxAdapter(
              child: Row(children: [
                Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                        color: AppTheme.navy,
                        borderRadius: BorderRadius.circular(13)),
                    child: const Icon(Icons.newspaper, color: Colors.white)),
                const SizedBox(width: 10),
                const Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text('Daily Updates',
                          style: TextStyle(
                              fontSize: 19, fontWeight: FontWeight.w900)),
                      Text('THURSDAY, DECEMBER 25',
                          style: TextStyle(
                              fontSize: 9,
                              letterSpacing: 1.1,
                              color: Colors.blueGrey)),
                    ])),
                IconButton(
                    onPressed: () => context.push('/search'),
                    icon: const Icon(Icons.search)),
                IconButton(
                    onPressed: () => context.push('/notifications'),
                    icon: const Icon(Icons.notifications_none)),
              ]),
            )),
        SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            sliver: SliverToBoxAdapter(
              child: Text('Your world, at a glance.',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w900)),
            )),
        SliverToBoxAdapter(
            child: SizedBox(
                height: 48,
                child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: [
                      'For You',
                      'Pakistan',
                      'World',
                      'Business',
                      'Technology',
                      'Sports'
                    ]
                        .map((e) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ActionChip(
                                  label: Text(e),
                                  onPressed: () => context.go('/categories')),
                            ))
                        .toList()))),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: const Color(0xFFFFEEEE),
                    borderRadius: BorderRadius.circular(14)),
                child: const Row(children: [
                  Icon(Icons.bolt, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(
                      child: Text(
                          'BREAKING  •  Stay informed with verified updates',
                          style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF991B1B),
                              fontSize: 12))),
                ]),
              ),
            )),
        const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            sliver: SliverToBoxAdapter(
                child: SectionTitle('Top Stories', action: 'See all'))),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: AppTheme.navy,
                    borderRadius: BorderRadius.circular(20)),
                child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DAILY BRIEFING',
                          style: TextStyle(
                              color: Color(0xFF93C5FD),
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                              fontSize: 10)),
                      SizedBox(height: 10),
                      Text('The stories shaping your day',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 22)),
                      SizedBox(height: 6),
                      Text(
                          'A concise selection of important updates from around the world.',
                          style: TextStyle(color: Colors.white70, height: 1.4)),
                    ]),
              ),
            )),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
            sliver: SliverList.separated(
              itemCount: demoArticles.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) => ArticleCard(
                  article: demoArticles[i],
                  onTap: () => context.push('/article/${demoArticles[i].id}')),
            )),
        SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18)),
                child: const Row(children: [
                  Icon(Icons.cloud_outlined, size: 34, color: AppTheme.blue),
                  SizedBox(width: 12),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('Weather snapshot',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                            'Connect a weather provider to show local conditions.',
                            style: TextStyle(
                                fontSize: 12, color: Colors.blueGrey)),
                      ])),
                  Text('--°',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                ]),
              ),
            )),
      ])),
    );
  }
}
