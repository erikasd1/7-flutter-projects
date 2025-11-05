// File: lib/home_page.dart
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _hobbyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Colors.blue, // Header biru
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 16),
            
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nama',
                hintText: 'Masukkan nama kamu',
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _hobbyController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Hobi',
                hintText: 'Masukkan hobi kamu',
              ),
            ),
            const SizedBox(height: 20),
            
            ElevatedButton(
              onPressed: () {
                String name = _nameController.text.trim();
                String hobby = _hobbyController.text.trim();
                
                if (name.isEmpty || hobby.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Mohon isi semua field!'),
                      duration: Duration(seconds: 1),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                
                Navigator.pushNamed(
                  context,
                  '/second',
                  arguments: {'name': name, 'hobby': hobby},
                );
              },
              child: const Text('Go to Second Page'),
            ),
            const SizedBox(height: 30),
            
            const Text(
              'Dibuat oleh Erika Sita Dewi',
              style: TextStyle(
                fontSize: 12,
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