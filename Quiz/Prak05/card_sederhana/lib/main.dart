import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), 
      home: const BiodataCardPage(),
    );
  }
}

class BiodataCardPage extends StatelessWidget {
  const BiodataCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 95, 187), // Warna background gelap kehijauan
      appBar: AppBar(
        title: const Text("Card Sederhana"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Judul Tugas
              const Text(
                "Aplikasi Biodata Mahasiswa",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              Container(
                width: 250,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2E2E), // Warna card gelap
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 1. Bagian Gambar (Foto)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                      child: Image.asset('lib/assets/teacher.png', // Placeholder gambar
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Fitria Dwi anggraeni",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "NPM: 4523210142", // Ganti dengan NPM kamu
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 15),
                          
                          // 3. Tombol Follow (seperti di gambar)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2D4F4F),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text("Follow"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // --- END CARD DESIGN ---
            ],
          ),
        ),
      ),
    );
  }
}