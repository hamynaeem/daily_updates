import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  String language = 'English';
  String region = 'Pakistan + International';
  final interests = <String>{'Pakistan', 'World', 'Technology', 'Sports'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(24), children: [
        const SizedBox(height: 34),
        Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
                color: AppTheme.navy, borderRadius: BorderRadius.circular(22)),
            child: const Icon(Icons.newspaper_rounded,
                color: Colors.white, size: 40)),
        const SizedBox(height: 22),
        const Text('Everything Important.\nEvery Day.',
            style: TextStyle(
                fontSize: 30, fontWeight: FontWeight.w900, height: 1.12)),
        const SizedBox(height: 10),
        const Text('Your daily briefing for Pakistan and the world.',
            style: TextStyle(color: Colors.blueGrey, fontSize: 15)),
        const SizedBox(height: 34),
        const Text('Choose your language',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
            spacing: 10,
            children: ['English', 'اردو']
                .map((v) => ChoiceChip(
                      label: Text(v),
                      selected: language == v,
                      onSelected: (_) => setState(() => language = v),
                    ))
                .toList()),
        const SizedBox(height: 24),
        const Text('Your news region',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: region,
          items: ['Pakistan + International', 'Pakistan', 'International']
              .map((v) => DropdownMenuItem(value: v, child: Text(v)))
              .toList(),
          onChanged: (v) => setState(() => region = v ?? region),
        ),
        const SizedBox(height: 24),
        const Text('Choose your interests',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'Pakistan',
              'World',
              'Politics',
              'Business',
              'Technology',
              'Sports',
              'Education',
              'Science'
            ]
                .map((v) => FilterChip(
                      label: Text(v),
                      selected: interests.contains(v),
                      onSelected: (s) => setState(
                          () => s ? interests.add(v) : interests.remove(v)),
                    ))
                .toList()),
        const SizedBox(height: 34),
        FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: AppTheme.navy,
              padding: const EdgeInsets.all(17)),
          onPressed: () => context.go('/home'),
          child: const Text('Continue as Guest'),
        ),
        TextButton(
            onPressed: () => context.go('/home'),
            child: const Text('I’ll personalize later')),
      ])),
    );
  }
}
