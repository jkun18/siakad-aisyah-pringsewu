import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/mahasiswa.dart';
import '../models/jadwal.dart';
import '../models/krs.dart';
import '../models/nilai.dart';

/// Semua akses data (API) aplikasi SIAKAD dilakukan lewat Cloud Firestore.
/// Struktur koleksi:
///  - mahasiswa/{uid}         -> profil mahasiswa
///  - jadwal/{id}             -> jadwal kuliah (per prodi & semester)
///  - krs/{id}                -> KRS milik mahasiswa (field: nim)
///  - nilai/{id}              -> nilai/KHS milik mahasiswa (field: nim)
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ---------- MAHASISWA ----------
  Stream<Mahasiswa?> getMahasiswa(String uid) {
    return _db.collection('mahasiswa').doc(uid).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return Mahasiswa.fromMap(doc.id, doc.data()!);
    });
  }

  // ---------- JADWAL ----------
  Stream<List<Jadwal>> getJadwal({String? prodi, int? semester}) {
    Query<Map<String, dynamic>> q = _db.collection('jadwal');
    if (prodi != null) q = q.where('prodi', isEqualTo: prodi);
    if (semester != null) q = q.where('semester', isEqualTo: semester);
    return q.snapshots().map((snap) =>
        snap.docs.map((d) => Jadwal.fromMap(d.id, d.data())).toList());
  }

  // ---------- KRS ----------
  Stream<List<Krs>> getKrs(String nim) {
    return _db
        .collection('krs')
        .where('nim', isEqualTo: nim)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Krs.fromMap(d.id, d.data())).toList());
  }

  // ---------- NILAI ----------
  Stream<List<Nilai>> getNilai(String nim) {
    return _db
        .collection('nilai')
        .where('nim', isEqualTo: nim)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Nilai.fromMap(d.id, d.data())).toList());
  }

  /// Hitung IPK dari daftar nilai (bobot per SKS)
  double hitungIpk(List<Nilai> daftarNilai) {
    if (daftarNilai.isEmpty) return 0.0;
    double totalBobot = 0;
    int totalSks = 0;
    for (final n in daftarNilai) {
      totalBobot += n.nilaiAngka * n.sks;
      totalSks += n.sks;
    }
    if (totalSks == 0) return 0.0;
    return totalBobot / totalSks;
  }
}
