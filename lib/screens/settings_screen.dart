import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool enabled = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      enabled = prefs.getBool("notifications") ?? true;
    });
  }

  void toggle(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setBool("notifications", value);

    setState(() {
      enabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: SwitchListTile(
        title: const Text("Enable Notifications"),
        value: enabled,
        onChanged: toggle,
      ),
    );
  }
}
