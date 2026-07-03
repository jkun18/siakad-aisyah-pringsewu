import 'package:flutter/material.dart';
import '../../models/krs.dart';
import '../../theme/app_theme.dart';

class KrsDetailScreen extends StatelessWidget {
  final Krs krs;
  const KrsDetailScreen({super.key, required this.krs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mata Kuliah')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(krs.mataKuliah,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('${krs.sks} SKS • Semester ${krs.semester}', style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person_outline_rounded, color: AppColors.primary),
              title: const Text('Dosen Pengampu', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              subtitle: Text(krs.dosen, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.verified_outlined, color: AppColors.primary),
              title: const Text('Status', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              subtitle: Text(krs.status, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}
