import 'package:flutter/material.dart';

class TutorLoginPage extends StatelessWidget {
  const TutorLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        title: const Text('Login Tutor'),
        backgroundColor: const Color(0xff3f8fc8),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Halaman Sign In / Sign Up Tutor',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}