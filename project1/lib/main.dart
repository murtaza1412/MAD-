import 'package:flutter/material.dart';
import 'Home_screen.dart';

void main() {
  runApp(const SmartLightApp());
}

class SmartLightApp extends StatelessWidget {
  const SmartLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Light App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),
      home: const HomeScreen(),
    );
  }
}
