class Mahasiswa {
  final String nim;
  final String nama;
  final String prodi;
  final int semester;
  final String angkatan;
  final String email;
  final String? fotoUrl;
  final String? alamat;
  final String? noHp;

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.semester,
    required this.angkatan,
    required this.email,
    this.fotoUrl,
    this.alamat,
    this.noHp,
  });

  factory Mahasiswa.fromMap(String id, Map<String, dynamic> map) {
    return Mahasiswa(
      nim: map['nim'] ?? id,
      nama: map['nama'] ?? '-',
      prodi: map['prodi'] ?? '-',
      semester: (map['semester'] ?? 0) is int
          ? map['semester'] ?? 0
          : int.tryParse('${map['semester']}') ?? 0,
      angkatan: map['angkatan'] ?? '-',
      email: map['email'] ?? '-',
      fotoUrl: map['foto_url'],
      alamat: map['alamat'],
      noHp: map['no_hp'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nim': nim,
      'nama': nama,
      'prodi': prodi,
      'semester': semester,
      'angkatan': angkatan,
      'email': email,
      'foto_url': fotoUrl,
      'alamat': alamat,
      'no_hp': noHp,
    };
  }
}
