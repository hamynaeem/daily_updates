import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {
  bool breaking = true, daily = true, dark = false;
  String language = 'English';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('PREFERENCES', style: TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.bold, fontSize: 11)),
      ListTile(title: const Text('Language'), subtitle: Text(language), trailing: const Icon(Icons.chevron_right), onTap: () async {
        final value = await showModalBottomSheet<String>(context: context, builder: (ctx) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(title: const Text('English'), onTap: () => Navigator.pop(ctx, 'English')),
          ListTile(title: const Text('اردو'), onTap: () => Navigator.pop(ctx, 'اردو')),
        ])));
        if (value != null) setState(() => language = value);
      }),
      SwitchListTile(value: dark, onChanged: (v) => setState(() => dark = v), title: const Text('Dark appearance')),
      const Divider(),
      const Text('NOTIFICATIONS', style: TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.bold, fontSize: 11)),
      SwitchListTile(value: breaking, onChanged: (v) => setState(() => breaking = v), title: const Text('Breaking news')),
      SwitchListTile(value: daily, onChanged: (v) => setState(() => daily = v), title: const Text('Daily briefing')),
    ]),
  );
}
