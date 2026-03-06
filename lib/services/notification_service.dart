import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fcm_demo/models/notification_payload.dart';
import 'package:fcm_demo/routes/app_router.dart';
import 'package:fcm_demo/services/firestore_service.dart';
import 'package:fcm_demo/utils/logger.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final FirestoreService _firestoreService = FirestoreService();

  /// Инициализация NotificationService
  Future<void> init() async {
    Logger.info("Initializing NotificationService...");
    await _requestPermission();
    await _initLocalNotifications();
    await _saveDeviceToken();
    _listenTokenRefresh();
    _setupMessageHandlers();
    Logger.info("NotificationService initialized successfully.");
  }

  /// Запрос разрешений
  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    Logger.info("FCM Permission: ${settings.authorizationStatus}");
  }

  /// Инициализация локальных уведомлений
  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);

    await _localNotifications.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (details) {
        if (details.payload != null) {
          final payload = NotificationPayload.fromMap({"id": details.payload});
          Logger.debug("Local notification clicked: ${details.payload}");
          _navigate(payload);
        }
      },
    );
    Logger.info("Local notifications initialized.");
  }

  /// Сохранение токена в Firestore
  Future<void> _saveDeviceToken() async {
    try {
      final token = await _messaging.getToken();
      Logger.debug("FCM Token: $token");
      if (token != null) {
        await _firestoreService.saveDeviceToken(token);
      }
    } catch (e) {
      Logger.error("Failed to save device token", e);
    }
  }

  /// Обновление токена при refresh
  void _listenTokenRefresh() {
    _messaging.onTokenRefresh.listen((newToken) async {
      Logger.info("FCM Token refreshed: $newToken");
      await _firestoreService.updateDeviceToken(newToken);
    });
  }

  /// Настройка обработки уведомлений
  void _setupMessageHandlers() {
    // Foreground
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Clicked (background)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);

    // Terminated
    _checkInitialMessage();
  }

  /// Foreground уведомление
  void _handleForegroundMessage(RemoteMessage message) {
    Logger.info("Foreground notification received: ${message.data}");
    _showLocalNotification(message);
  }

  /// Clicked notification
  void _handleNotificationClick(RemoteMessage message) {
    Logger.info("Notification clicked (background): ${message.data}");
    final payload = NotificationPayload.fromMap(message.data);
    _navigate(payload);
  }

  /// Проверка уведомления при запуске приложения (terminated)
  Future<void> _checkInitialMessage() async {
    final message = await FirebaseMessaging.instance.getInitialMessage();
    if (message != null) {
      Logger.info("Opened from terminated state: ${message.data}");
      final payload = NotificationPayload.fromMap(message.data);
      _navigate(payload);
    }
  }

  /// Показ локального уведомления (foreground)
  void _showLocalNotification(RemoteMessage message) {
    final androidDetails = AndroidNotificationDetails(
      "default_channel",
      "Default Notifications",
      channelDescription: "General notifications",
      importance: Importance.max,
      priority: Priority.high,
    );

    final details = NotificationDetails(android: androidDetails);

    _localNotifications.show(
      id: 0,
      title: message.notification?.title ?? "Notification",
      body: message.notification?.body ?? "",
      notificationDetails: details,
      payload: message.data["id"],
    );

    Logger.debug(
      "Local notification shown with payload: ${message.data["id"]}",
    );
  }

  /// Навигация по payload
  void _navigate(NotificationPayload payload) {
    if (payload.type == "item" && payload.id != null) {
      Logger.info(
        "Navigating to NotificationDetailsScreen with id: ${payload.id}",
      );
      AppRouter.openNotification(payload.id!);
    }
  }
}
