import 'package:flutter/material.dart';
// Import your screens
import 'screens/main_navigation_screen.dart';
import 'screens/home_screen.dart';
import 'screens/news_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/datas_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Routing Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Set the initial route to our Main Navigation Shell
      initialRoute: '/',
      // Register all your routes here
      routes: {
        '/': (context) => const MainNavigationScreen(),
        '/home': (context) => const HomeScreen(),
        '/news': (context) => const NewsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/datas': (context) => const DatasScreen(),
      },
    );
  }
}
