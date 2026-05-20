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
      title: 'Tugas Praktikum Profil',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const InputDataPage(),
    );
  }
}

// 1. HALAMAN INPUT DATA
class InputDataPage extends StatefulWidget {
  const InputDataPage({super.key});

  @override
  State<InputDataPage> createState() => _InputDataPageState();
}

class _InputDataPageState extends State<InputDataPage> {
  // Controller untuk mengambil data dari inputan
  final TextEditingController namaController = TextEditingController();
  final TextEditingController tglLahirController = TextEditingController();
  final TextEditingController kelaminController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController agamaController = TextEditingController();
  final TextEditingController pendidikanController = TextEditingController();
  final TextEditingController hpController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Data Diri"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Silakan lengkapi data profil Anda di bawah ini:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),
            _buildTextField(namaController, "Nama Lengkap", Icons.person),
            _buildTextField(tglLahirController, "Tempat/Tgl Lahir", Icons.calendar_month),
            _buildTextField(kelaminController, "Jenis Kelamin", Icons.wc),
            _buildTextField(alamatController, "Alamat", Icons.home),
            _buildTextField(agamaController, "Agama", Icons.favorite),
            _buildTextField(pendidikanController, "Pendidikan", Icons.school),
            _buildTextField(hpController, "No. HP/WA", Icons.phone),
            _buildTextField(emailController, "Email", Icons.email),
            const SizedBox(height: 30),
            
            // TOMBOL NAVIGASI KE HALAMAN PROFIL
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  // Mengirim data ke halaman ProfilePage
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(
                        data: {
                          'nama': namaController.text,
                          'tgl': tglLahirController.text,
                          'jk': kelaminController.text,
                          'alamat': alamatController.text,
                          'agama': agamaController.text,
                          'pendidikan': pendidikanController.text,
                          'hp': hpController.text,
                          'email': emailController.text,
                        },
                      ),
                    ),
                  );
                },
                child: const Text("Lihat Profil", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk membuat TextField yang seragam
  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.teal),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}

// 2. HALAMAN PROFIL (Tampilan Akhir)
class ProfilePage extends StatelessWidget {
  final Map<String, String> data;
  const ProfilePage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Hijau dengan Foto
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 60, color: Colors.grey),
                ),
                const SizedBox(height: 15),
                Text(
                  data['nama']!,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  data['pendidikan']!,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          
          // List Detail Data
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildProfileItem(Icons.calendar_month, "Tempat/Tgl Lahir", data['tgl']!),
                _buildProfileItem(Icons.wc, "Jenis Kelamin", data['jk']!),
                _buildProfileItem(Icons.home, "Alamat", data['alamat']!),
                _buildProfileItem(Icons.favorite, "Agama", data['agama']!),
                _buildProfileItem(Icons.phone, "No. HP/WA", data['hp']!),
                _buildProfileItem(Icons.email, "Email", data['email']!),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
      ),
    );
  }
}