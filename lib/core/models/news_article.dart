class NewsArticle {
  const NewsArticle({
    required this.id, required this.title, required this.category,
    required this.source, required this.time, required this.summary,
    required this.imageUrl, this.isBreaking = false,
  });

  final String id, title, category, source, time, summary, imageUrl;
  final bool isBreaking;
}

const demoArticles = <NewsArticle>[
  NewsArticle(
    id: '1', title: 'Pakistan announces new initiatives for digital innovation',
    category: 'Pakistan', source: 'Daily Updates Desk', time: '12 min ago',
    summary: 'A quick overview of the latest developments and what they could mean for people and businesses.',
    imageUrl: 'https://images.unsplash.com/photo-1529107386315-e1a2ed48a620', isBreaking: true,
  ),
  NewsArticle(
    id: '2', title: 'The latest technology trends shaping everyday life',
    category: 'Technology', source: 'Tech Brief', time: '35 min ago',
    summary: 'A concise look at emerging tools, products and ideas in the technology sector.',
    imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475',
  ),
  NewsArticle(
    id: '3', title: 'Global markets watch key economic signals',
    category: 'Business', source: 'World Business', time: '1 hour ago',
    summary: 'Markets and businesses are following several important economic indicators.',
    imageUrl: 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3',
  ),
  NewsArticle(
    id: '4', title: 'A new season brings fresh stories from the world of sport',
    category: 'Sports', source: 'Sports Desk', time: '2 hours ago',
    summary: 'Highlights, fixtures and the stories sports fans are following today.',
    imageUrl: 'https://images.unsplash.com/photo-1461896836934- voices',
  ),
];
