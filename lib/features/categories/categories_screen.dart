import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
  static const items = [
    ('Pakistan', Icons.flag_outlined), ('World', Icons.public),
    ('Politics', Icons.account_balance), ('Business', Icons.business_center_outlined),
    ('Technology', Icons.memory), ('Sports', Icons.sports_cricket),
    ('Education', Icons.school_outlined), ('Science', Icons.science_outlined),
    ('Health', Icons.health_and_safety_outlined), ('Entertainment', Icons.movie_outlined),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Explore categories', style: TextStyle(fontWeight: FontWeight.w800))),
    body: GridView.builder(
      padding: const EdgeInsets.all(18), itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.35),
      itemBuilder: (context, i) => InkWell(
        onTap: () => context.push('/search'),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Icon(items[i].$2, color: const Color(0xFF2563EB), size: 28),
            Text(items[i].$1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          ]),
        ),
      ),
    ),
  );
}
