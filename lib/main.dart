import 'package:flutter/material.dart';
import 'package:travello_app/home_screen.dart';
import 'package:travello_app/login_screen.dart';
import 'package:travello_app/register_screen.dart';
import 'package:travello_app/routes.dart';
import 'package:travello_app/splash_screen.dart';

void main() {
  runApp(const TravelloApp());
}

class TravelloApp extends StatelessWidget {
  const TravelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splashScreen,
      routes: {
        Routes.splashScreen: (context) => SplashScreen(),
        Routes.loginScreen: (context) => LoginScreen(),
        Routes.registerScreen: (context) => RegisterScreen(),
        Routes.homeScreen: (context) => HomeScreen(),
      },
    );
  }
}
