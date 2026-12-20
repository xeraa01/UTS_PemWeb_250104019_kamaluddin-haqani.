
import 'package:flutter/material.dart';
import '../models/buku.dart';
import 'tombol_favorit.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({
    super.key,
    required this.buku,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  buku.judul.isNotEmpty
                      ? buku.judul[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      buku.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${buku.penulis} · ${buku.tahun}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(buku.status),
                      backgroundColor: buku.tersedia
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      labelStyle: TextStyle(
                        color: buku.tersedia
                            ? Colors.green.shade800
                            : Colors.orange.shade800,
                        fontSize: 11,
                      ),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),

              const TombolFavorit(),
            ],
          ),
        ),
      ),
    );
  }
}
