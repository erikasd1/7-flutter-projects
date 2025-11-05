import 'package:flutter/material.dart';

class ProdukDetail extends StatelessWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  const ProdukDetail({
    Key? key,
    required this.kodeProduk,
    required this.namaProduk,
    this.harga,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final hargaAsli = harga ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.inventory_2_rounded,
                size: 100,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 20),

            Text("Kode:",
                style: Theme.of(context).textTheme.titleSmall),
            Text(
              kodeProduk ?? 'Tidak ada data',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            Text("Nama:",
                style: Theme.of(context).textTheme.titleSmall),
            Text(
              namaProduk ?? 'Tidak ada data',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            Text("Harga:",
                style: Theme.of(context).textTheme.titleSmall),
            Text(
              'Rp ${hargaAsli.toString()}',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Colors.green),
            ),

            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                child: const Text('Kembali ke Form'),
              ),
            ),
            const SizedBox(height: 20),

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
    );
  }
}

