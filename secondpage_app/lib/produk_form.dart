import 'package:flutter/material.dart';
import 'produk_detail.dart'; // Import halaman detail

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    super.dispose();
  }

  void _kirimData() {
    String kode = _kodeController.text;
    String nama = _namaController.text;
    int harga = int.tryParse(_hargaController.text) ?? 0;

    // 🔹 Validasi sederhana
    if (kode.isEmpty || nama.isEmpty || harga <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pastikan semua data terisi dengan benar!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // 🔹 Jika valid, tampilkan pesan dan pindah ke detail
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data berhasil dikirim!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProdukDetail(
          kodeProduk: kode,
          namaProduk: nama,
          harga: harga,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Produk'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.shopping_bag_rounded,
                color: Colors.blueAccent,
                size: 100,
              ),
              const SizedBox(height: 20),

              TextField(
                controller: _kodeController,
                decoration: const InputDecoration(
                  labelText: "Kode Produk",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Produk",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _hargaController,
                decoration: const InputDecoration(
                  labelText: "Harga",
                  prefixText: "Rp ",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _kirimData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Lihat Detail'),
              ),

              const SizedBox(height: 30),
              const Center(
                child: Text(
                  'Dibuat oleh Erika Sita Dewi',
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
