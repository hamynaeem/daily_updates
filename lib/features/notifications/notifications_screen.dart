import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Notifications')),
    body: ListView(padding: const EdgeInsets.all(18), children: const [
      ListTile(leading: CircleAvatar(child: Icon(Icons.bolt)), title: Text('Your updates will appear here'), subtitle: Text('Breaking news and selected topic alerts.')),
      SizedBox(height: 12),
      Text('Notifications are demo placeholders until Firebase Cloud Messaging is configured.', style: TextStyle(color: Colors.blueGrey)),
    ]),
  );
}
