
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'widgets/main_layout.dart';

final appRouter = GoRouter(
  errorBuilder: (context, state) {
    return MainLayout(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 80,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              '404',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text('Halaman tidak ditemukan'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  },
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BerandaPage(),
        ),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final id = int.tryParse(
              state.pathParameters['id'] ?? '',
            ) ?? -1;

            return DetailBukuPage(id: id);
          },
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
      ],
    ),
  ],
);
