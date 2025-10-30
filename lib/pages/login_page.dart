// Import package Flutter untuk membuat UI
import 'package:flutter/material.dart';
// Import AuthService buatan sendiri untuk menangani login Firebase
import '../services/auth_service.dart';
// Import FirebaseAuth untuk autentikasi Firebase
import 'package:firebase_auth/firebase_auth.dart';

// Membuat widget Stateful karena kita butuh state untuk loading, input, dsb.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// State class untuk mengatur logika dan tampilan LoginPage
class _LoginPageState extends State<LoginPage> {
  // Kunci form untuk validasi input form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil nilai dari TextField
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  // Variabel untuk menampilkan loading indicator
  bool _loading = false;

  // Instance dari AuthService untuk login Firebase
  final auth = AuthService();

  // Fungsi untuk proses login
  void _login() async {
    // Cek apakah form valid (tidak kosong dan format benar)
    if (!_formKey.currentState!.validate()) return;

    // Tampilkan indikator loading
    setState(() => _loading = true);

    try {
      // Coba login menggunakan email & password yang diinput user
      await auth.login(_emailCtrl.text.trim(), _passwordCtrl.text.trim());

      // Jika widget sudah tidak aktif, hentikan eksekusi (mencegah error)
      if (!mounted) return;

      // Jika login sukses, arahkan ke halaman Home dan hapus semua route sebelumnya
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    } on FirebaseAuthException catch (e) {
      // Tangani error dari Firebase (contoh: user tidak ditemukan, password salah)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Email atau password salah')),
        );
      }
    } catch (e) {
      // Tangani error lain yang tidak terduga
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Terjadi kesalahan: $e')),
        );
      }
    } finally {
      // Matikan loading indicator setelah proses login selesai
      if (mounted) setState(() => _loading = false);
    }
  }

  // Dispose controller untuk mencegah memory leak
  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ambil tema bawaan aplikasi (warna, font, dsb.)
    final theme = Theme.of(context);

    return Scaffold(
      // Latar belakang akan otomatis menggunakan warna dari tema (Colors.teal.shade50)
      body: Center(
        // Membuat konten berada di tengah layar
        child: SingleChildScrollView(
          // Supaya halaman bisa di-scroll jika layar kecil
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Card(
            // Membuat tampilan seperti kartu (putih dengan bayangan)
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8, // Bayangan kartu dibuat lebih halus
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Form(
                key: _formKey, // Hubungkan form dengan formKey
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Ikon gembok di bagian atas, disesuaikan dengan warna tema
                    Icon(Icons.lock_person_sharp,
                        size: 80, color: Colors.teal.shade300),
                    const SizedBox(height: 16),

                    // Teks judul halaman login
                    Text(
                      "Selamat Datang Kembali",
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Subjudul kecil
                    Text(
                      "Login untuk melanjutkan",
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 32),

                    // ====== Input Email ======
                    TextFormField(
                      controller: _emailCtrl, // Hubungkan controller email
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email_outlined),
                        labelText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      // Validasi sederhana agar email berisi '@'
                      validator: (v) =>
                          v!.contains('@') ? null : 'Email tidak valid',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    // ====== Input Password ======
                    TextFormField(
                      controller: _passwordCtrl,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline),
                        labelText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      obscureText:
                          true, // Menyembunyikan teks (karakter jadi titik)
                      // Validasi agar tidak kosong
                      validator: (v) => v!.isEmpty
                          ? 'Password tidak boleh kosong'
                          : null,
                    ),
                    const SizedBox(height: 24),

                    // ===== Tombol Login atau Loading =====
                    _loading
                        ? const CircularProgressIndicator(color: Colors.teal) // Jika loading, tampilkan spinner teal
                        : SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                // Warna tombol disesuaikan dengan tema utama
                                backgroundColor: Colors.teal,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: _login, // Jalankan fungsi login saat ditekan
                              child: const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                    const SizedBox(height: 16),

                    // ===== Link ke Halaman Register =====
                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                          context, '/register'),
                      child: Text(
                        'Belum punya akun? Register',
                        style: TextStyle(
                          // Warna teks disesuaikan dengan tema
                          color: Colors.teal.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}