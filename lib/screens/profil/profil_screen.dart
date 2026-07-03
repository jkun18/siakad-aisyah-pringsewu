import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/error_state_widget.dart';
import '../login_screen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun ini?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child:
                const Text('Keluar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await AuthService().logout();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final firestore = FirestoreService();
    final uid = auth.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: StreamBuilder(
        stream: firestore.getMahasiswa(uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Memuat profil...');
          }
          if (snapshot.hasError) {
            return ErrorStateWidget(
                message: 'Gagal memuat profil.\n${snapshot.error}');
          }
          final mhs = snapshot.data;
          if (mhs == null) {
            return const ErrorStateWidget(
                message: 'Data mahasiswa tidak ditemukan.');
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.primaryDark]),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person,
                          color: Colors.white, size: 52),
                    ),
                    const SizedBox(height: 14),
                    Text(mhs.nama,
                        style: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.bold)),
                    Text(mhs.nim,
                        style: const TextStyle(color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _InfoTile(
                  icon: Icons.school_outlined,
                  label: 'Program Studi',
                  value: mhs.prodi),
              _InfoTile(
                  icon: Icons.filter_9_plus_rounded,
                  label: 'Semester',
                  value: '${mhs.semester}'),
              _InfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: 'Angkatan',
                  value: mhs.angkatan),
              _InfoTile(
                  icon: Icons.email_outlined, label: 'Email', value: mhs.email),
              if (mhs.noHp != null)
                _InfoTile(
                    icon: Icons.phone_outlined,
                    label: 'No. HP',
                    value: mhs.noHp!),
              if (mhs.alamat != null)
                _InfoTile(
                    icon: Icons.home_outlined,
                    label: 'Alamat',
                    value: mhs.alamat!),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmLogout(context),
                  icon:
                      const Icon(Icons.logout_rounded, color: AppColors.error),
                  label: const Text('Keluar',
                      style: TextStyle(color: AppColors.error)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(label,
            style:
                const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        subtitle: Text(value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      ),
    );
  }
}
