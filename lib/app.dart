import 'package:flutter/material.dart';

import 'features/dashboard/dashboard_screen.dart';

class PhotoMindApp extends StatelessWidget {
  const PhotoMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF315CDB);
    return MaterialApp(
      title: 'PhotoMind AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        cardTheme: CardTheme(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
