import 'package:flutter/material.dart';

import 'features/auth/auth_gate.dart';

class PhotoMindApp extends StatelessWidget {
  const PhotoMindApp({super.key, required this.firebaseReady});

  final bool firebaseReady;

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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
      home: firebaseReady
          ? const AuthGate()
          : const _FirebaseSetupScreen(),
    );
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  const _FirebaseSetupScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, size: 52, color: Color(0xFF315CDB)),
                SizedBox(height: 18),
                Text('PhotoMind AI', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text(
                  'Firebase is not configured yet. Complete the Android setup guide and add your Firebase app configuration to enable Google sign-in.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
