import 'dart:ui';

import 'package:firebase_auth_training/core/theme/app_theme.dart';
import 'package:firebase_auth_training/features/authentication/presentation/managers/auth_strings.dart';
import 'package:firebase_auth_training/features/authentication/presentation/pages/auth_gate_page.dart';
import 'package:firebase_auth_training/features/notifications/data/firebase_messaging_service.dart';
import 'package:firebase_auth_training/features/notifications/presentation/providers/notification_providers.dart';
import 'package:firebase_auth_training/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Capture Flutter framework errors.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Capture uncaught asynchronous errors.
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(notificationInitializationProvider);

    return MaterialApp(
      title: AuthStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AuthGatePage(),
    );
  }
}
