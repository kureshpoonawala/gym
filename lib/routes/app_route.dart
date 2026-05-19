import 'package:flutter/material.dart';
import '../features/home/Forget_password.dart';
import '../features/auth/Email_Verification.dart';
import '../features/auth/login.dart';
import '../features/auth/signup.dart';
import '../features/home/Home.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/gender.dart';
import '../features/onboarding/age.dart';
import '../features/onboarding/Height.dart';
import '../features/onboarding/Weight.dart';
import '../features/exercises/chest_screen.dart';
import '../features/exercises/back_screen.dart';
import '../features/exercises/legs_screen.dart';
import '../features/exercises/shoulders_screen.dart';
import '../features/exercises/arms_screen.dart';
import '../features/exercises/full_body_screen.dart';

class approuter {
  static const String splash = '/';
  static const String gender = '/about_yourself';
  static const String age = '/age';
  static const String Height = '/height';
  static const String Weight = '/weight';
  static const String signup = '/signupscreen';
  static const String login = '/loginscreen';
  static const String Home = '/home';
  static const String Forget_password = '/forget_password';
  static const String verification = '/email_verify';
  
  // Exercise Routes
  static const String chest = '/chest';
  static const String back = '/back';
  static const String legs = '/legs';
  static const String shoulders = '/shoulders';
  static const String arms = '/arms';
  static const String fullBody = '/full_body';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const splashscreen());
      case gender:
        return MaterialPageRoute(builder: (_) => const about_yourself());
      case age:
        return MaterialPageRoute(builder: (_) => const Age1());
      case Height:
        return MaterialPageRoute(builder: (_) => const height());
      case Weight:
        return MaterialPageRoute(builder: (_) => const weight());
      case signup:
        return MaterialPageRoute(builder: (_) => const signupscreen());
      case login:
        return MaterialPageRoute(builder: (_) => const loginscreen());
      case Home:
        return MaterialPageRoute(builder: (_) => const home());
      case Forget_password:
        return MaterialPageRoute(builder: (_) => const forget_password());
      case verification:
        return MaterialPageRoute(builder: (_) => const email_verify());
      
      // Exercise Route Implementation
      case chest:
        return MaterialPageRoute(builder: (_) => const ChestScreen());
      case back:
        return MaterialPageRoute(builder: (_) => const BackScreen());
      case legs:
        return MaterialPageRoute(builder: (_) => const LegsScreen());
      case shoulders:
        return MaterialPageRoute(builder: (_) => const ShouldersScreen());
      case arms:
        return MaterialPageRoute(builder: (_) => const ArmsScreen());
      case fullBody:
        return MaterialPageRoute(builder: (_) => const FullBodyScreen());

      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(
            child: Text("No Routes Found"),
          ),
        ));
    }
  }
}
