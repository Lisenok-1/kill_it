import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const KillItApp());
}

class KillItApp extends StatelessWidget {
  const KillItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
