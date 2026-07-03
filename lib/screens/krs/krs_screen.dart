import 'package:flutter/material.dart';
import '../../models/krs.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/error_state_widget.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/search_filter_bar.dart';
import 'krs_detail_screen.dart';

class KrsScreen extends StatefulWidget {
  const KrsScreen({super.key});

  @override
  State<KrsScreen> createState() => _KrsScreenState();
}

class _KrsScreenState extends State<KrsScreen> {
  final _firestore = FirestoreService();
  final _auth = AuthService();
  String _searchQuery = '';
  String? _filterSemester;

  @override
  Widget build(BuildContext context) {
    final nim = _auth.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('KRS - Kartu Rencana Studi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SearchFilterBar(
              hintText: 'Cari mata kuliah...',
              onSearchChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              filterValue: _filterSemester,
              filterOptions: const ['1', '2', '3', '4', '5', '6', '7', '8'],
              filterLabel: 'Filter Semester',
              onFilterChanged: (v) => setState(() => _filterSemester = v),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: StreamBuilder<List<Krs>>(
                stream: _firestore.getKrs(nim),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LoadingWidget(message: 'Memuat data KRS...');
                  }
                  if (snapshot.hasError) {
                    return ErrorStateWidget(
                      message: 'Gagal memuat KRS.\n${snapshot.error}',
                      onRetry: () => setState(() {}),
                    );
                  }
                  var data = snapshot.data ?? [];

                  if (_filterSemester != null) {
                    data = data.where((k) => k.semester.toString() == _filterSemester).toList();
                  }
                  if (_searchQuery.isNotEmpty) {
                    data = data.where((k) => k.mataKuliah.toLowerCase().contains(_searchQuery)).toList();
                  }

                  if (data.isEmpty) {
                    return const EmptyStateWidget(message: 'Belum ada mata kuliah di KRS');
                  }

                  final totalSks = data.fold<int>(0, (sum, k) => sum + k.sks);

                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Total ${data.length} mata kuliah • $totalSks SKS',
                          style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemCount: data.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final k = data[index];
                            return Card(
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(12),
                                title: Text(k.mataKuliah, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text('${k.sks} SKS • ${k.dosen}'),
                                trailing: _StatusChip(status: k.status),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => KrsDetailScreen(krs: k)),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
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

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status.toLowerCase()) {
      case 'disetujui':
        color = AppColors.success;
        break;
      case 'menunggu':
        color = AppColors.warning;
        break;
      default:
        color = AppColors.primary;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}
