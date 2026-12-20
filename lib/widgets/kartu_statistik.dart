
import 'package:flutter/material.dart';

class KartuStatistik extends StatelessWidget {
  final IconData ikon;
  final int angka;
  final String label;

  const KartuStatistik({
    super.key,
    required this.ikon,
    required this.angka,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              ikon,
              size: 30,
              color: Colors.blue,
            ),
            const SizedBox(height: 10),
            Text(
              '$angka',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
