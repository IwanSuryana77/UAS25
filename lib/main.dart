import 'package:absenin_app/pages/home_pages.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AbsensiApp());
}

class AbsensiApp extends StatelessWidget {
  const AbsensiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.grey.shade100,
        primaryColor: const Color(0xFF0A73FF),
      ),
      home: const HomePage(),
    );
  }
}
