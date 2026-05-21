import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app_theme.dart';
import 'Screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding
      .ensureInitialized();

  await Hive.initFlutter();

  runApp(
    const ProviderScope(
      child: NewsApp(),
    ),
  );
}

class NewsApp extends ConsumerWidget {
  const NewsApp({super.key});

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final darkMode =
    ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner:
      false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: darkMode
          ? ThemeMode.dark
          : ThemeMode.light,
      home: const SplashScreen(),
    );
  }
}