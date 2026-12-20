
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/buku_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftarBuku = BukuService.semua;
    final lebar = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade700,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 20,
                          bottom: 25,
                          right: 100,
                          child: Text(
                            'Selamat datang di PustakaKu',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: lebar < 400 ? 20 : 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Positioned(
                          right: 20,
                          top: 45,
                          child: Icon(
                            Icons.menu_book,
                            size: 90,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Statistik Buku',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: KartuStatistik(
                          ikon: Icons.menu_book,
                          angka: daftarBuku.length,
                          label: 'Total Buku',
                        ),
                      ),
                      Expanded(
                        child: KartuStatistik(
                          ikon: Icons.book,
                          angka: BukuService.jumlahTersedia,
                          label: 'Tersedia',
                        ),
                      ),
                      Expanded(
                        child: KartuStatistik(
                          ikon: Icons.bookmark,
                          angka: BukuService.jumlahDipinjam,
                          label: 'Dipinjam',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Koleksi Terbaru',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go('/buku'),
                        child: const Text('Lihat semua buku'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ...daftarBuku.take(3).map(
                    (buku) => BukuCard(
                      buku: buku,
                      onTap: () => context.push('/buku/${buku.id}'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
