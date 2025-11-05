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
      title: 'User Input Example',
      home: UserInputPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Halaman harus StatefulWidget untuk menyimpan input text
class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  _UserInputPageState createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  // 1. State untuk menyimpan teks input
  String _inputText = "";

  // Tambahan: mood emoji
  String _emoji = ""; // Menyimpan emoji berdasarkan mood

  // 2. Controller (opsional untuk onChanged, tapi bagus untuk praktik)
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose(); // Jangan lupa dispose controller
    super.dispose();
  }

  // Tambahan: Fungsi untuk mendeteksi mood dan memilih emoji
  void _updateEmoji(String mood) {
    String lowercaseMood = mood.toLowerCase();

    if (lowercaseMood.contains("senang") ||
        lowercaseMood.contains("bahagia") ||
        lowercaseMood.contains("gembira")) {
      _emoji = "😊";
    } else if (lowercaseMood.contains("sedih")) {
      _emoji = "😢";
    } else if (lowercaseMood.contains("biasa")) {
      _emoji = "😐";
    } else if (lowercaseMood.contains("marah")) {
      _emoji = "😠";
    } else if (lowercaseMood.contains("takut")) {
      _emoji = "😨";
    } else if (lowercaseMood.contains("malu")) {
      _emoji = "😳";
    } else {
      _emoji = "🤔"; // jika tidak dikenali
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Checker'),
        backgroundColor: Colors.lightBlueAccent, // header biru
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // 3. TextField untuk input
            TextField(
              controller: _controller, // Menggunakan controller
              // 4. Callback onChanged dipanggil setiap ada perubahan
              onChanged: (value) {
                // 5. Update state menggunakan setState
                setState(() {
                  _inputText = value; // Simpan nilai terbaru
                  _updateEmoji(_inputText); // Tambahan: update emoji berdasarkan mood
                });
                debugPrint('Current text: $_inputText'); // Opsional: Cek console
              },
              decoration: const InputDecoration(
                labelText: 'Masukkan mood kamu',
                hintText: 'Contoh: senang, sedih, biasa...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            // 6. Tampilkan state yang sudah diupdate
            Text(
              'Kamu mengetik: $_inputText',
              style: const TextStyle(fontSize: 18),
            ),

            // Tambahan: tampilkan emoji mood
            if (_emoji.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  _emoji,
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.pinkAccent,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Tombol untuk clear text menggunakan controller
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent, // tombol biru
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _controller.clear(); // Bersihkan textfield
                setState(() {
                  _inputText = ""; // Update state juga
                  _emoji = ""; // Hapus emoji juga
                });
              },
              child: const Text('Clear Text'),
            ),

            const SizedBox(height: 40),

            // Tambahan: identitas pembuat aplikasi
            const Text(
              'Dibuat oleh Erika Sita Dewi',
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
