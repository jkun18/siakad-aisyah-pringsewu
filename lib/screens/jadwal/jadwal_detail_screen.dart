import 'package:flutter/material.dart';
import '../../models/jadwal.dart';
import '../../theme/app_theme.dart';

class JadwalDetailScreen extends StatelessWidget {
  final Jadwal jadwal;
  const JadwalDetailScreen({super.key, required this.jadwal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jadwal')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(jadwal.mataKuliah,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('${jadwal.sks} SKS', style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _DetailTile(icon: Icons.calendar_today_rounded, label: 'Hari', value: jadwal.hari),
          _DetailTile(
              icon: Icons.access_time_rounded,
              label: 'Waktu',
              value: '${jadwal.jamMulai} - ${jadwal.jamSelesai}'),
          _DetailTile(icon: Icons.meeting_room_rounded, label: 'Ruang', value: jadwal.ruang),
          _DetailTile(icon: Icons.person_outline_rounded, label: 'Dosen Pengampu', value: jadwal.dosen),
          _DetailTile(icon: Icons.school_outlined, label: 'Program Studi', value: jadwal.prodi),
          _DetailTile(icon: Icons.filter_9_plus_rounded, label: 'Semester', value: '${jadwal.semester}'),
        ],
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        subtitle: Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      ),
    );
  }
}
