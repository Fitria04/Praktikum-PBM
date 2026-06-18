import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'awal/awal.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lebgggumgjdiyigvsxvm.supabase.co',
    anonKey: 'sb_publishable_V2-H9IVI_4aKJtfvkndQxw_ZmcM0rUs',
  );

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
        scaffoldBackgroundColor: const Color(0xffd5dde3),
      ),
      home: const AwalPage(),
    );
  }
}