import 'package:flutter/material.dart';
import 'package:fcm_demo/screens/notification_details_screen.dart';

class AppRouter {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static void openNotification(String id) {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => NotificationDetailsScreen(id: id)),
    );
  }
}
