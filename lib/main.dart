import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/kitchendashboard.dart';
import 'package:flutter_application_1/Screens/kitchendisplay.dart';
import 'package:flutter_application_1/Screens/vendor.dart';
import 'package:flutter_application_1/Screens/createaccount.dart';
import 'package:flutter_application_1/Screens/login.dart';
import 'package:flutter_application_1/screens/Welcome.dart';
import 'package:flutter_application_1/screens/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",
      routes: {
        "/": (context) => const SplashScreen(),
        "/Welcome": (context) => const Welcome(),
        "/login": (context) => Login(),
        "/kitchendiplasy": (context) => Kitchendisplay(),
        "/createaccount": (context) => const Createaccount(),
        "/inventory": (context) => const Createaccount(),
        "/vendor": (context) => Vendor(),
        "/kitchendashboard": (context) => Kitchendashboard(),
      },
    );
  }
}
