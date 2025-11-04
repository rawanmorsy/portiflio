import 'package:flutter/material.dart';
import 'package:portfilio/screens/welcome_screen.dart';


void main() {
  runApp(PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      home: WelcomeScreen(),
    );
  }
}
