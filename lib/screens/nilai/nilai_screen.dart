import 'package:flutter/material.dart';
import '../../models/nilai.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/error_state_widget.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/search_filter_bar.dart';
import 'nilai_detail_screen.dart';

class NilaiScreen extends StatefulWidget {
  const NilaiScreen({super.key});

  @override
  State<NilaiScreen> createState() => _NilaiScreenState();
}

class _NilaiScreenState extends State<NilaiScreen> {
  final _firestore = FirestoreService();
  final _auth = AuthService();
  String _searchQuery = '';
  String? _filterSemester;

  @override
  Widget build(BuildContext context) {
    final nim = _auth.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Nilai / KHS')),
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
              child: StreamBuilder<List<Nilai>>(
                stream: _firestore.getNilai(nim),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LoadingWidget(message: 'Memuat nilai...');
                  }
                  if (snapshot.hasError) {
                    return ErrorStateWidget(
                      message: 'Gagal memuat data nilai.\n${snapshot.error}',
                      onRetry: () => setState(() {}),
                    );
                  }
                  final allData = snapshot.data ?? [];
                  var data = allData;

                  if (_filterSemester != null) {
                    data = data.where((n) => n.semester.toString() == _filterSemester).toList();
                  }
                  if (_searchQuery.isNotEmpty) {
                    data = data.where((n) => n.mataKuliah.toLowerCase().contains(_searchQuery)).toList();
                  }

                  if (allData.isEmpty) {
                    return const EmptyStateWidget(message: 'Belum ada data nilai');
                  }

                  final ipk = _firestore.hitungIpk(allData);

                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primary, AppColors.primaryDark],
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('IPK Kumulatif', style: TextStyle(color: Colors.white, fontSize: 14)),
                            Text(ipk.toStringAsFixed(2),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: data.isEmpty
                            ? const EmptyStateWidget(message: 'Mata kuliah tidak ditemukan')
                            : ListView.separated(
                                itemCount: data.length,
                                separatorBuilder: (_, __) => const SizedBox(height: 10),
                                itemBuilder: (context, index) {
                                  final n = data[index];
                                  return Card(
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.all(12),
                                      title: Text(n.mataKuliah, style: const TextStyle(fontWeight: FontWeight.w600)),
                                      subtitle: Text('${n.sks} SKS • Semester ${n.semester}'),
                                      trailing: _GradeBadge(huruf: n.nilaiHuruf),
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => NilaiDetailScreen(nilai: n)),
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

class _GradeBadge extends StatelessWidget {
  final String huruf;
  const _GradeBadge({required this.huruf});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
      child: Text(huruf, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}
