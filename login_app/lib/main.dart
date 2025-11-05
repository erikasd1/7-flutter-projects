// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const LoginApp());
}

class LoginApp extends StatefulWidget {
  const LoginApp({super.key});

  @override
  _LoginAppState createState() => _LoginAppState();
}

class _LoginAppState extends State<LoginApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: darkMode
          ? ThemeData.dark().copyWith(
              primaryColor: Colors.blue,
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  textStyle: const TextStyle(fontSize: 14),
                ),
              ),
            )
          : ThemeData(
              primarySwatch: Colors.blue,
              visualDensity: VisualDensity.adaptivePlatformDensity,
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  textStyle: const TextStyle(fontSize: 14),
                ),
              ),
            ),
      home: LoginPage(
        darkMode: darkMode,
        toggleDarkMode: () {
          setState(() {
            darkMode = !darkMode;
          });
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginPage extends StatelessWidget {
  final bool darkMode;
  final VoidCallback toggleDarkMode;

  const LoginPage({super.key, required this.darkMode, required this.toggleDarkMode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
        backgroundColor: Colors.blue, // Header biru
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Icon(Icons.lock_outline, size: 80, color: Colors.blue),
              const SizedBox(height: 40),

              // Input Username
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Enter your username or email',
                  labelText: 'Username/Email',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Input Password
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_open_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Login
              ElevatedButton(
                onPressed: () {
                  debugPrint('Login button pressed');
                },
                child: const Text('LOGIN'),
              ),
              const SizedBox(height: 10),

              // Tombol Dark/Light mode
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkMode ? Colors.grey[800] : Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  textStyle: const TextStyle(fontSize: 12),
                ),
                onPressed: toggleDarkMode,
                child: Text(darkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode'),
              ),
              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                  debugPrint('Forgot password tapped');
                },
                child: const Text('Forgot Password?'),
              ),

              const SizedBox(height: 30),

              // Identitas pembuat aplikasi
              const Center(
                child: Text(
                  'Dibuat oleh Erika Sita Dewi',
                  style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
