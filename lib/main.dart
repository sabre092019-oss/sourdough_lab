import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'config/firebase_config.dart';
import 'config/hive_config.dart';
import 'config/router_config.dart';
import 'config/theme_config.dart';
import 'core/di/service_locator.dart';
import 'core/utils/app_logger.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppLogger.info('Firebase initialized successfully');

    // Initialize Hive
    await Hive.initFlutter();
    await HiveConfig.registerAdapters();
    await HiveConfig.openBoxes();
    AppLogger.info('Hive initialized successfully');

    // Setup Service Locator
    setupServiceLocator();
    AppLogger.info('Service Locator setup completed');
  } catch (e, stackTrace) {
    AppLogger.error('Initialization error', e, stackTrace);
    rethrow;
  }

  runApp(
    const ProviderScope(
      child: SourdoughLabApp(),
    ),
  );
}

class SourdoughLabApp extends ConsumerWidget {
  const SourdoughLabApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    final appTheme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      title: 'Sourdough Lab',
      theme: appTheme.lightTheme(),
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,
      builder: (context, child) {
        return child ?? const SizedBox();
      },
    );
  }
}
