import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminForgotPasswordPage extends StatefulWidget {
  final String emailAwal;

  const AdminForgotPasswordPage({
    super.key,
    required this.emailAwal,
  });

  @override
  State<AdminForgotPasswordPage> createState() =>
      _AdminForgotPasswordPageState();
}

class _AdminForgotPasswordPageState extends State<AdminForgotPasswordPage> {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final supabase = Supabase.instance.client;

  bool isLoading = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> simpanPasswordBaru() async {
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty || confirmPassword.isEmpty) {
      tampilkanPesan('Password dan konfirmasi password wajib diisi.');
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
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        if (widget.emailAwal.isEmpty) {
          tampilkanPesan(
            'Isi email di halaman login dulu, lalu klik lupa kata sandi.',
          );
          return;
        }

        await supabase.auth.resetPasswordForEmail(widget.emailAwal);

        tampilkanPesan(
          'Link reset password sudah dikirim ke ${widget.emailAwal}. Cek email kamu.',
        );
        return;
      }

      await supabase.auth.updateUser(
        UserAttributes(
          password: password,
        ),
      );

      if (!mounted) return;

      tampilkanPesan('Password berhasil diperbarui.');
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

  void kembaliKeLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffd5dde3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom -
                    48,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Lupa kata Sandi',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 34),

                    Center(
                      child: Image.asset(
                        'assets/images/e-Absensi Les.png',
                        width: screenWidth * 0.42,
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Center(
                      child: Text(
                        'e-Absensi Les',
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff0c8a4b),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Center(
                      child: Text(
                        'Lupa Kata Sandi?',
                        style: TextStyle(
                          fontSize: 30,
                          color: Color(0xff064d99),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Center(
                      child: GestureDetector(
                        onTap: kembaliKeLogin,
                        child: const Text(
                          '< Kembali Halaman Masuk',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 50),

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

                    const SizedBox(height: 22),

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

                    const Spacer(),

                    Center(
                      child: SizedBox(
                        width: 150,
                        height: 38,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff3f8fc8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: isLoading ? null : simpanPasswordBaru,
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
                                  'Simpan Password',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 34),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black,
        fontWeight: FontWeight.w500,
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
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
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