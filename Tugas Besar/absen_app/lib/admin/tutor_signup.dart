import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TutorSignupPage extends StatefulWidget {
  const TutorSignupPage({super.key});

  @override
  State<TutorSignupPage> createState() => _TutorSignupPageState();
}

class _TutorSignupPageState extends State<TutorSignupPage> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  final supabase = Supabase.instance.client;

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> buatAkunTutor() async {
    final username = usernameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (username.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      tampilkanPesan('Semua data wajib diisi.');
      return;
    }

    if (password != confirmPassword) {
      tampilkanPesan('Password dan konfirmasi password tidak sama.');
      return;
    }

    if (password.length < 6) {
      tampilkanPesan('Password minimal 6 karakter.');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final adminUser = supabase.auth.currentUser;

      final response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'username': username,
          'role': 'tutor',
          'created_by': adminUser?.id,
        },
      );

      final user = response.user;
      if(user != null){
        await supabase.from('profiles').insert({
          'id':user.id,
          'username':username,
          'email': email,
          'role': 'tutor',
          'created_by': adminUser?.id,
        });
      }
      
      if (!mounted) return;

      tampilkanPesan('Akun tutor berhasil dibuat oleh admin.');
      Navigator.pop(context);
    } on AuthException catch (e) {
      tampilkanPesan(e.message);
    } catch (e) {
      tampilkanPesan('Terjadi kesalahan: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        backgroundColor: const Color(0xff3f8fc8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffd5dde3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Color(0xff064d99),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Image.asset(
                  'assets/images/e-Absensi Les.png',
                  width: screenWidth * 0.40,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 8),

                const Text(
                  'e-Absensi Les',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xff0c8a4b),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'BUAT AKUN TUTOR',
                  style: TextStyle(
                    fontSize: 26,
                    color: Color(0xff064d99),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                buildLabel('Username Tutor'),
                buildTextField(
                  controller: usernameController,
                  hintText: 'FitriaDwi',
                ),

                const SizedBox(height: 14),

                buildLabel('Masukkan Email*'),
                buildTextField(
                  controller: emailController,
                  hintText: 'fitriawd1234@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                ),

                const SizedBox(height: 14),

                buildLabel('Password*'),
                buildPasswordField(
                  controller: passwordController,
                  obscureText: obscurePassword,
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),

                const SizedBox(height: 14),

                buildLabel('Konfirmasi Password*'),
                buildPasswordField(
                  controller: confirmPasswordController,
                  obscureText: obscureConfirmPassword,
                  onPressed: () {
                    setState(() {
                      obscureConfirmPassword = !obscureConfirmPassword;
                    });
                  },
                ),

                const SizedBox(height: 34),

                SizedBox(
                  width: 130,
                  height: 38,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff3f8fc8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: isLoading ? null : buatAkunTutor,
                    child: isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Buat',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }

  Widget buildPasswordField({
    required TextEditingController controller,
    required bool obscureText,
    required VoidCallback onPressed,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        suffixIcon: IconButton(
          onPressed: onPressed,
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            size: 20,
          ),
        ),
      ),
    );
  }
}