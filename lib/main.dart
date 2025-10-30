import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/register_page.dart';

void main() async {
  // Memastikan semua widget Flutter sudah diinisialisasi sebelum menjalankan aplikasi
  WidgetsFlutterBinding.ensureInitialized();
  // Menginisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catatan Harian Mahasiswa',
      debugShowCheckedModeBanner: false,
      // Mengubah tema aplikasi agar sesuai dengan HomePage
      theme: ThemeData(
        // Menggunakan skema warna utama Teal
        primarySwatch: Colors.teal,
        // Menetapkan warna utama (digunakan oleh komponen seperti AppBar)
        primaryColor: Colors.teal,
        // Menyesuaikan warna latar belakang Scaffold secara global
        scaffoldBackgroundColor: Colors.teal.shade50,
        // Tema untuk AppBar agar konsisten di seluruh aplikasi
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white, // Warna untuk teks dan ikon di AppBar
          elevation: 4,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20, // Ukuran font standar untuk judul AppBar
          ),
        ),
        // Tema untuk FloatingActionButton
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      // AuthWrapper akan menjadi halaman pertama yang ditampilkan
      home: const AuthWrapper(),
      // Mendefinisikan rute navigasi aplikasi
      routes: {
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/home': (_) => const HomePage(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // StreamBuilder memantau status autentikasi pengguna secara real-time
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Jika koneksi masih dalam status menunggu, tampilkan loading indicator
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Scaffold ditambahkan agar loading indicator memiliki latar belakang yang sesuai tema
          return const Scaffold(
            body: Center(
              // CircularProgressIndicator disesuaikan dengan warna tema
              child: CircularProgressIndicator(
                color: Colors.teal,
              ),
            ),
          );
        }
        // Jika pengguna sudah login (data tidak null), arahkan ke HomePage
        if (snapshot.hasData && snapshot.data != null) {
          return const HomePage();
        }
        // Jika tidak, arahkan ke LoginPage
        return const LoginPage();
      },
    );
  }
}