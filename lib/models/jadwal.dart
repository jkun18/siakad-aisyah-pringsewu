class Jadwal {
  final String id;
  final String hari;
  final String mataKuliah;
  final String dosen;
  final String jamMulai;
  final String jamSelesai;
  final String ruang;
  final int sks;
  final String prodi;
  final int semester;

  Jadwal({
    required this.id,
    required this.hari,
    required this.mataKuliah,
    required this.dosen,
    required this.jamMulai,
    required this.jamSelesai,
    required this.ruang,
    required this.sks,
    required this.prodi,
    required this.semester,
  });

  factory Jadwal.fromMap(String id, Map<String, dynamic> map) {
    return Jadwal(
      id: id,
      hari: map['hari'] ?? '-',
      mataKuliah: map['mata_kuliah'] ?? '-',
      dosen: map['dosen'] ?? '-',
      jamMulai: map['jam_mulai'] ?? '-',
      jamSelesai: map['jam_selesai'] ?? '-',
      ruang: map['ruang'] ?? '-',
      sks: (map['sks'] is int) ? map['sks'] : int.tryParse('${map['sks']}') ?? 0,
      prodi: map['prodi'] ?? '-',
      semester: (map['semester'] is int) ? map['semester'] : int.tryParse('${map['semester']}') ?? 0,
    );
  }
}
