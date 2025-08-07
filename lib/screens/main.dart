import 'package:disasterapp/screens/alert_screen.dart';
import 'package:flutter/material.dart';
import 'splash_screen.dart';


void main() {
  runApp(const SahayiApp(home:AlertScreen(),));

}

class SahayiApp extends StatelessWidget {
  final Widget home;

  const SahayiApp({super.key, required this.home});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SAHAYI',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
