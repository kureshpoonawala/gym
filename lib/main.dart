import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_app/views/API_HOME.dart';
import 'package:gym_app/views/PostApi_UI.dart';
import 'firebase_options.dart';
import 'routes/app_route.dart';

Future<void> main() async {
  // Catch errors at the very top level
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Slight delay to allow emulator surface to stabilize
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint("Firebase initialized successfully");
    } catch (e) {
      debugPrint("Firebase initialization error: $e");
    }

    runApp(
      const ProviderScope(
        child: MyApp(),
      ),
    );
  }, (error, stack) {
    debugPrint("CRITICAL ERROR: $error");
    debugPrint(stack.toString());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym App',
      debugShowCheckedModeBanner: false,
      //initialRoute: approuter.splash,
      //onGenerateRoute: approuter.generateRoute,
      home: post(),
    );
  }
}
