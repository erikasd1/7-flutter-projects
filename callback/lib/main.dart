YG KE 5

// File: lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Callback Example',
      home: CallbackExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Bisa StatelessWidget karena state tidak berubah di widget ini
class CallbackExample extends StatelessWidget {
  const CallbackExample({super.key});

  // 1. Definisikan fungsi yang akan dijadikan callback
  void _showMessage(BuildContext context, String message) {
    // Gunakan ScaffoldMessenger untuk menampilkan SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Action: $message'),
        duration: const Duration(seconds: 1), // Durasi tampil
      ),
    );
    debugPrint('Action performed: $message'); // Cetak juga ke console
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Callback Example'),
        backgroundColor: Colors.blue, // Header biru
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Tambahan ikon menarik di atas tombol
            const Icon(
              Icons.touch_app_rounded,
              size: 80,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 16),

            // 2. Tombol yang menggunakan _showMessage sebagai bagian dari callbacknya
            ElevatedButton(
              onPressed: () {
                // Panggil callback lama
                _showMessage(context, 'ElevatedButton Pressed!');
                // Logika tambahan: muncul "Hai"
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Hai!'),
                    duration: Duration(seconds: 1),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Press Me (ElevatedButton)'),
            ),
            const SizedBox(height: 20),

            // 4. Contoh lain dengan InkWell (untuk efek ripple)
            InkWell(
              onTap: () {
                // Callback lama
                _showMessage(context, 'InkWell Tapped!');
                // Logika tambahan: muncul "Hello"
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Hello!'),
                    duration: Duration(seconds: 1),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              onLongPress: () {
                _showMessage(context, 'InkWell Long Pressed!');
              },
              splashColor: Colors.amber.withOpacity(0.5), // Warna efek ripple
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Text('Tap or Long Press Me (InkWell)'),
              ),
            ),
            const SizedBox(height: 30),

            // Identitas pembuat aplikasi
            const Text(
              'Dibuat oleh Erika Sita Dewi',
              style: TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
