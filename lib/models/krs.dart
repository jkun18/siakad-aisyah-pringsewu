class Krs {
  final String id;
  final String nim;
  final String mataKuliah;
  final String dosen;
  final int sks;
  final int semester;
  final String status;

  Krs({
    required this.id,
    required this.nim,
    required this.mataKuliah,
    required this.dosen,
    required this.sks,
    required this.semester,
    required this.status,
  });

  factory Krs.fromMap(String id, Map<String, dynamic> map) {
    return Krs(
      id: id,
      nim: map['nim'] ?? '-',
      mataKuliah: map['mata_kuliah'] ?? '-',
      dosen: map['dosen'] ?? '-',
      sks: (map['sks'] is int) ? map['sks'] : int.tryParse('${map['sks']}') ?? 0,
      semester: (map['semester'] is int) ? map['semester'] : int.tryParse('${map['semester']}') ?? 0,
      status: map['status'] ?? 'Diambil',
    );
  }
}
