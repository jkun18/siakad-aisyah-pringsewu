import 'package:flutter/material.dart';
import '../../models/jadwal.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/error_state_widget.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/search_filter_bar.dart';
import 'jadwal_detail_screen.dart';

class JadwalScreen extends StatefulWidget {
  const JadwalScreen({super.key});

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  final _firestore = FirestoreService();
  String _searchQuery = '';
  String? _filterHari;

  static const List<String> _hariList = [
    'Senin', 'Selasa', 'Rabu', 'Kamis', "Jum'at", 'Sabtu'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SearchFilterBar(
              hintText: 'Cari mata kuliah...',
              onSearchChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              filterValue: _filterHari,
              filterOptions: _hariList,
              filterLabel: 'Filter Hari',
              onFilterChanged: (v) => setState(() => _filterHari = v),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: StreamBuilder<List<Jadwal>>(
                stream: _firestore.getJadwal(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LoadingWidget(message: 'Memuat jadwal...');
                  }
                  if (snapshot.hasError) {
                    return ErrorStateWidget(
                      message: 'Gagal memuat jadwal kuliah.\n${snapshot.error}',
                      onRetry: () => setState(() {}),
                    );
                  }
                  var data = snapshot.data ?? [];

                  if (_filterHari != null) {
                    data = data.where((j) => j.hari == _filterHari).toList();
                  }
                  if (_searchQuery.isNotEmpty) {
                    data = data
                        .where((j) => j.mataKuliah.toLowerCase().contains(_searchQuery) ||
                            j.dosen.toLowerCase().contains(_searchQuery))
                        .toList();
                  }

                  if (data.isEmpty) {
                    return const EmptyStateWidget(
                      message: 'Jadwal tidak ditemukan',
                      icon: Icons.event_busy_rounded,
                    );
                  }

                  return ListView.separated(
                    itemCount: data.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final j = data[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.menu_book_rounded, color: AppColors.primary),
                          ),
                          title: Text(j.mataKuliah, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('${j.hari} • ${j.jamMulai}-${j.jamSelesai} • ${j.ruang}'),
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => JadwalDetailScreen(jadwal: j)),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
