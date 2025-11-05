// File: lib/main.dart
import 'package:flutter/material.dart';
import 'home_page.dart'; // Import halaman home
import 'second_page.dart'; // Import halaman kedua

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation with Data Passing',
      // 1. Tentukan rute awal
      initialRoute: '/',
      // 2. Definisikan semua rute yang tersedia
      routes: {
        '/': (context) => const HomePage(), // Rute '/' akan menampilkan HomePage
        // SecondPage akan menerima argumen, namun argumen akan diambil di onGenerateRoute/pushNamed
        '/second': (context) => const SecondPage(), 
      },
      debugShowCheckedModeBanner: false,
    );
  }
}