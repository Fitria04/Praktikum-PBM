import 'package:flutter/material.dart';

class AdminLoginPage extends StatelessWidget {
  const AdminLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        title: const Text('Login Admin'),
        backgroundColor: const Color(0xff3f8fc8),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Halaman Sign In / Sign Up Admin',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}