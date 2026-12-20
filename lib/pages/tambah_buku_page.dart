
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/validators.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();

  String? _kategori;
  bool _tersedia = true;

  void _simpan() {
    if (_formKey.currentState!.validate()) {
      final buku = Buku(
        id: BukuService.idBaru,
        judul: _judulController.text.trim(),
        penulis: _penulisController.text.trim(),
        tahun: int.parse(_tahunController.text),
        kategori: _kategori!,
        tersedia: _tersedia,
      );

      BukuService.tambah(buku);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Buku ${buku.judul} berhasil ditambahkan',
          ),
          backgroundColor: Colors.green,
        ),
      );

      context.go('/buku');
    }
  }

  void _reset() {
    _formKey.currentState?.reset();

    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();

    setState(() {
      _kategori = null;
      _tersedia = true;
    });
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              autovalidateMode:
                  AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Tambah Koleksi Buku',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Silakan isi informasi buku berikut.',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _judulController,
                    decoration: const InputDecoration(
                      labelText: 'Judul Buku',
                      prefixIcon: Icon(Icons.book),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final hasil = Validators.wajib(v, 'Judul');

                      if (hasil != null) return hasil;

                      if (v!.trim().length < 3) {
                        return 'Judul minimal 3 karakter';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _penulisController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Penulis',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        Validators.wajib(v, 'Penulis'),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _tahunController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Tahun Terbit',
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                    validator: Validators.tahun,
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    value: _kategori,
                    decoration: const InputDecoration(
                      labelText: 'Kategori Buku',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Novel',
                        child: Text('Novel'),
                      ),
                      DropdownMenuItem(
                        value: 'Pengembangan Diri',
                        child: Text('Pengembangan Diri'),
                      ),
                      DropdownMenuItem(
                        value: 'Teknologi',
                        child: Text('Teknologi'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _kategori = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Kategori wajib dipilih';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Buku tersedia'),
                    value: _tersedia,
                    onChanged: (value) {
                      setState(() {
                        _tersedia = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  FilledButton.icon(
                    onPressed: _simpan,
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan'),
                  ),

                  const SizedBox(height: 10),

                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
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
