class Nilai {
  final String id;
  final String nim;
  final String mataKuliah;
  final int semester;
  final int sks;
  final String nilaiHuruf;
  final double nilaiAngka;

  Nilai({
    required this.id,
    required this.nim,
    required this.mataKuliah,
    required this.semester,
    required this.sks,
    required this.nilaiHuruf,
    required this.nilaiAngka,
  });

  factory Nilai.fromMap(String id, Map<String, dynamic> map) {
    return Nilai(
      id: id,
      nim: map['nim'] ?? '-',
      mataKuliah: map['mata_kuliah'] ?? '-',
      semester: (map['semester'] is int) ? map['semester'] : int.tryParse('${map['semester']}') ?? 0,
      sks: (map['sks'] is int) ? map['sks'] : int.tryParse('${map['sks']}') ?? 0,
      nilaiHuruf: map['nilai_huruf'] ?? '-',
      nilaiAngka: (map['nilai_angka'] is num) ? (map['nilai_angka'] as num).toDouble() : double.tryParse('${map['nilai_angka']}') ?? 0.0,
    );
  }
}
