import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/dependencies.dart';
import 'core/logging/app_logger.dart';

Future<void> bootstrap() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        appLogger.error(
          'Unhandled Flutter error',
          details.exception,
          details.stack,
        );
      };

      runApp(const AppDependencies(child: App()));
    },
    (error, stackTrace) {
      appLogger.error('Unhandled zone error', error, stackTrace);
      if (kDebugMode) {
        Zone.current.handleUncaughtError(error, stackTrace);
      }
    },
  );
}
