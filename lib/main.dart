import 'package:flutter/material.dart';
import 'pages/home.dart';

void main() {
  runApp(const PMobileApp());
}

class PMobileApp extends StatelessWidget {
  const PMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PMobile5',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}
