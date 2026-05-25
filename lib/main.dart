import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/progress_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProgressProvider(),
      child: const DSATrackerApp(),
    ),
  );
}

class DSATrackerApp extends StatelessWidget {
  const DSATrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, _) {
        return MaterialApp(
          title: 'DSA Patterns Tracker',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: provider.themeMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
