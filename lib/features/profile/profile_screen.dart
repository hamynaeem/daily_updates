import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Your profile', style: TextStyle(fontWeight: FontWeight.w800))),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF14243A), borderRadius: BorderRadius.circular(20)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.person, color: Colors.white)),
          SizedBox(height: 12),
          Text('Welcome, Guest', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Sign in to sync your preferences and saved stories.', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 16),
      ListTile(leading: const Icon(Icons.login), title: const Text('Continue with Google'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Connect Firebase Auth to enable Google sign-in.')))),
      ListTile(leading: const Icon(Icons.settings_outlined), title: const Text('Settings'), onTap: () => context.push('/settings')),
      ListTile(leading: const Icon(Icons.notifications_outlined), title: const Text('Notifications'), onTap: () => context.push('/notifications')),
      const ListTile(leading: Icon(Icons.privacy_tip_outlined), title: Text('Privacy policy')),
      const ListTile(leading: Icon(Icons.info_outline), title: Text('About Daily Updates')),
    ]),
  );
}
