import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/firestore_service.dart';
import '../../routes/app_route.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    super.initState();
    // Start the flow after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkupflow();
    });
  }

  void checkupflow() async {
    // Correctly wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // Not logged in
      Navigator.pushReplacementNamed(context, approuter.signup);
    } else {
      final iscomplete = await FirestoreService().isprofilecomplete();
      if (!mounted) return;

      if (iscomplete) {
        // Go to home
        Navigator.pushReplacementNamed(context, approuter.Home);
      } else {
        // Go to onboarding
        Navigator.pushReplacementNamed(context, approuter.age);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "lib/assests/gym.png",
                width: 300,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
