import 'package:flutter/material.dart';

class NotificationDetailsScreen extends StatelessWidget {
  final String id;

  const NotificationDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification Details")),
      body: Center(child: Text("Item id: $id")),
    );
  }
}
