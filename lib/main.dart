import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase options are generated per environment with FlutterFire CLI.
  // Until configured, the app launches in local preview mode.
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Authentication remains unavailable until Firebase is configured.
  }

  runApp(const PhotoMindApp());
}
