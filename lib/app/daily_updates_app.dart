import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/shell/app_shell.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/news/article_screen.dart';
import '../features/search/search_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/trending/trending_screen.dart';
import '../features/bookmarks/bookmarks_screen.dart';
import '../features/categories/categories_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/home/home_screen.dart';
import '../core/theme/app_theme.dart';

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
    ShellRoute(
      builder: (_, __, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(
            path: '/categories', builder: (_, __) => const CategoriesScreen()),
        GoRoute(path: '/trending', builder: (_, __) => const TrendingScreen()),
        GoRoute(path: '/saved', builder: (_, __) => const BookmarksScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
    GoRoute(
        path: '/article/:id',
        builder: (_, state) =>
            ArticleScreen(articleId: state.pathParameters['id']!)),
    GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
    GoRoute(
        path: '/notifications',
        builder: (_, __) => const NotificationsScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  ],
);

class DailyUpdatesApp extends StatelessWidget {
  const DailyUpdatesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Daily Updates',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
