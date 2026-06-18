import 'package:flutter/material.dart';
import 'awal/awal.dart';

void main() {
  runApp(const EAbsensiApp());
}

class EAbsensiApp extends StatelessWidget {
  const EAbsensiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'e-Absensi Les',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xfff4f4f4),
      ),
      home: const AwalPage(),
    );
  }
}