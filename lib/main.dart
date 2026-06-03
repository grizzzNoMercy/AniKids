import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/main_shell.dart';
import 'screens/catalog_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/quiz_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Force portrait mode
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  runApp(const SafariExplorerApp());
}

class SafariExplorerApp extends StatelessWidget {
  const SafariExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safari Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // Initial route
      initialRoute: '/',

      // Named routes
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const MainShell(),
        '/catalog': (context) => const CatalogScreen(),
        '/detail': (context) => const DetailScreen(),
        '/quiz': (context) => const QuizScreen(),
      },
    );
  }
}
