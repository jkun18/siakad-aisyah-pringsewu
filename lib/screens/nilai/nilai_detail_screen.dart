import 'package:flutter/material.dart';
import '../../models/nilai.dart';
import '../../theme/app_theme.dart';

class NilaiDetailScreen extends StatelessWidget {
  final Nilai nilai;
  const NilaiDetailScreen({super.key, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Nilai')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                Text(nilai.mataKuliah,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                Container(
                  width: 70,
                  height: 70,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Text(
                    nilai.nilaiHuruf,
                    style: const TextStyle(color: AppColors.primary, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.numbers_rounded, color: AppColors.primary),
              title: const Text('Nilai Angka', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              subtitle: Text('${nilai.nilaiAngka}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.filter_9_plus_rounded, color: AppColors.primary),
              title: const Text('SKS', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              subtitle: Text('${nilai.sks}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_view_month_rounded, color: AppColors.primary),
              title: const Text('Semester', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              subtitle: Text('${nilai.semester}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}
