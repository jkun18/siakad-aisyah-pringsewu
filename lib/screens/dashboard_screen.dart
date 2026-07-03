import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_state_widget.dart';
import 'jadwal/jadwal_screen.dart';
import 'krs/krs_screen.dart';
import 'nilai/nilai_screen.dart';
import 'profil/profil_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final firestore = FirestoreService();
    final uid = auth.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: StreamBuilder(
        stream: firestore.getMahasiswa(uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Memuat data mahasiswa...');
          }
          if (snapshot.hasError) {
            return ErrorStateWidget(message: 'Gagal memuat data: ${snapshot.error}');
          }
          final mhs = snapshot.data;
          return RefreshIndicator(
            onRefresh: () async {},
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white24,
                        child: Icon(Icons.person, color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat datang,',
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
                            ),
                            Text(
                              mhs?.nama ?? 'Mahasiswa',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${mhs?.prodi ?? '-'} • Semester ${mhs?.semester ?? '-'}',
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                const Text('Menu Cepat', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.3,
                  children: [
                    _MenuCard(
                      icon: Icons.calendar_month_rounded,
                      label: 'Jadwal Kuliah',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JadwalScreen())),
                    ),
                    _MenuCard(
                      icon: Icons.assignment_rounded,
                      label: 'KRS',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KrsScreen())),
                    ),
                    _MenuCard(
                      icon: Icons.grade_rounded,
                      label: 'Nilai / KHS',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NilaiScreen())),
                    ),
                    _MenuCard(
                      icon: Icons.person_rounded,
                      label: 'Profil Saya',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilScreen())),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.primary, size: 26),
              ),
              const SizedBox(height: 10),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}
