# Data Contoh (Dummy) untuk Firestore

Import data ini secara manual lewat Firebase Console (Firestore Database > Start Collection > Add Document),
atau otomatis lewat script di bawah. Ganti `<UID_MAHASISWA>` dengan **UID** hasil pendaftaran akun
di Firebase Authentication (Authentication > Users > kolom "User UID").

---

## Koleksi: `mahasiswa`
Document ID = UID user dari Firebase Auth (bukan NIM)

```json
{
  "nim": "230201045",
  "nama": "Ahmad Jundi Adzkia",
  "prodi": "Teknik Informatika",
  "semester": 6,
  "angkatan": "2023",
  "email": "jundi@aisyahpringsewu.ac.id",
  "no_hp": "081234567890",
  "alamat": "Pringsewu, Lampung"
}
```

## Koleksi: `jadwal` (auto-ID, bisa banyak dokumen)

```json
{ "mata_kuliah": "Pemrograman Mobile 2", "dosen": "Ratnasari, S.Kom., M.Kom", "hari": "Senin", "jam_mulai": "08:00", "jam_selesai": "10:30", "ruang": "Lab RPL 1", "sks": 3, "prodi": "Teknik Informatika", "semester": 6 }
```
```json
{ "mata_kuliah": "Kecerdasan Buatan", "dosen": "Dr. Fajar, M.Kom", "hari": "Selasa", "jam_mulai": "10:30", "jam_selesai": "13:00", "ruang": "Ruang 2.3", "sks": 3, "prodi": "Teknik Informatika", "semester": 6 }
```
```json
{ "mata_kuliah": "Metodologi Penelitian", "dosen": "Dewi Ambarwati, M.Kom", "hari": "Rabu", "jam_mulai": "08:00", "jam_selesai": "10:30", "ruang": "Ruang 1.2", "sks": 2, "prodi": "Teknik Informatika", "semester": 6 }
```

## Koleksi: `krs` (field `nim` harus SAMA dengan nim mahasiswa di atas)

```json
{ "nim": "230201045", "mata_kuliah": "Pemrograman Mobile 2", "dosen": "Ratnasari, S.Kom., M.Kom", "sks": 3, "semester": 6, "status": "Disetujui" }
```
```json
{ "nim": "230201045", "mata_kuliah": "Kecerdasan Buatan", "dosen": "Dr. Fajar, M.Kom", "sks": 3, "semester": 6, "status": "Disetujui" }
```
```json
{ "nim": "230201045", "mata_kuliah": "Metodologi Penelitian", "dosen": "Dewi Ambarwati, M.Kom", "sks": 2, "semester": 6, "status": "Menunggu" }
```

## Koleksi: `nilai` (field `nim` harus SAMA dengan nim mahasiswa)

```json
{ "nim": "230201045", "mata_kuliah": "Basis Data", "semester": 4, "sks": 3, "nilai_huruf": "A", "nilai_angka": 4.0 }
```
```json
{ "nim": "230201045", "mata_kuliah": "Struktur Data", "semester": 3, "sks": 3, "nilai_huruf": "A-", "nilai_angka": 3.7 }
```
```json
{ "nim": "230201045", "mata_kuliah": "Jaringan Komputer", "semester": 4, "sks": 2, "nilai_huruf": "B+", "nilai_angka": 3.3 }
```

Tips: kalau males input manual satu-satu di console, bisa pakai extension
**"Import/Export Collections"** di Firebase Console, atau tulis script Node.js kecil
pakai Firebase Admin SDK untuk bulk insert dari file JSON ini.
