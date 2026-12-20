
import 'package:flutter/material.dart';
import '../data/buku_service.dart';

class DetailBukuPage extends StatelessWidget {
  final int id;

  const DetailBukuPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final buku = BukuService.cariById(id);

    if (buku == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Buku tidak ditemukan'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali ke daftar'),
            ),
          ],
        ),
      );
    }

    return Center(
      child: Card(
        margin: const EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                buku.judul,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text('Penulis: ${buku.penulis}'),
              Text('Tahun: ${buku.tahun}'),
              Text('Kategori: ${buku.kategori}'),
              const SizedBox(height: 12),
              Chip(
                label: Text(buku.status),
                backgroundColor: buku.tersedia
                    ? Colors.green.shade100
                    : Colors.orange.shade100,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali ke daftar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
