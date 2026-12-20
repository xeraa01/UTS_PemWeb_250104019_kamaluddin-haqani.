
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  List<Buku> daftarBuku = [];
  String kataKunci = '';
  String kategori = 'Semua';
  bool tampilGrid = false;

  @override
  void initState() {
    super.initState();
    daftarBuku = BukuService.semua;
  }

  List<Buku> get hasilFilter {
    return daftarBuku.where((buku) {
      final cocokJudul = buku.judul
          .toLowerCase()
          .contains(kataKunci.toLowerCase());

      final cocokKategori =
          kategori == 'Semua' || buku.kategori == kategori;

      return cocokJudul && cocokKategori;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = hasilFilter;

    final kategoriList = [
      'Semua',
      ...daftarBuku.map((buku) => buku.kategori).toSet(),
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Cari judul buku...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  kataKunci = value;
                });
              },
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: kategori,
                    decoration: const InputDecoration(
                      labelText: 'Kategori',
                      border: OutlineInputBorder(),
                    ),
                    items: kategoriList.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        kategori = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  tooltip: 'Ganti tampilan',
                  onPressed: () {
                    setState(() {
                      tampilGrid = !tampilGrid;
                    });
                  },
                  icon: Icon(
                    tampilGrid ? Icons.view_list : Icons.grid_view,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Expanded(
              child: hasil.isEmpty
                  ? const Center(
                      child: Text('Buku tidak ditemukan'),
                    )
                  : tampilGrid
                      ? GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.85,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: hasil.length,
                          itemBuilder: (context, index) {
                            final buku = hasil[index];

                            return BukuCard(
                              buku: buku,
                              onTap: () {
                                context.push('/buku/${buku.id}');
                              },
                            );
                          },
                        )
                      : ListView.builder(
                          itemCount: hasil.length,
                          itemBuilder: (context, index) {
                            final buku = hasil[index];

                            return BukuCard(
                              buku: buku,
                              onTap: () {
                                context.push('/buku/${buku.id}');
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
