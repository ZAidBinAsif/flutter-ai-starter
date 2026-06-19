import 'dart:developer' as developer;

class AppLogger {
  const AppLogger();

  void info(String message, {Object? error, StackTrace? stackTrace}) {
    developer.log(message, name: 'app', error: error, stackTrace: stackTrace);
  }

  void error(String message, Object error, StackTrace? stackTrace) {
    developer.log(
      message,
      name: 'app',
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

const AppLogger appLogger = AppLogger();
