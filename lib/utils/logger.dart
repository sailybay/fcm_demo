class Logger {
  // Префикс для удобства
  static const String _prefix = "[FCM Demo]";

  // Лог информационных сообщений
  static void info(String message) {
    final time = DateTime.now().toIso8601String();
    print("$_prefix [INFO] [$time]: $message");
  }

  // Лог ошибок
  static void error(String message, [dynamic error]) {
    final time = DateTime.now().toIso8601String();
    print("$_prefix [ERROR] [$time]: $message");
    if (error != null) {
      print(error);
    }
  }

  // Лог предупреждений
  static void warn(String message) {
    final time = DateTime.now().toIso8601String();
    print("$_prefix [WARN] [$time]: $message");
  }

  // Лог debug
  static void debug(String message) {
    final time = DateTime.now().toIso8601String();
    print("$_prefix [DEBUG] [$time]: $message");
  }
}
