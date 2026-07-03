# SIAKAD Universitas Aisyah Pringsewu (Flutter)

Aplikasi mobile Sistem Informasi Akademik (SIAKAD) untuk UAS **Pemrograman Mobile 2**.
Dibangun dengan **Flutter** dan **Firebase (Authentication + Firestore)** sebagai API/backend.

## Fitur

- 🔐 Login mahasiswa (Firebase Authentication)
- 🏠 Dashboard ringkasan mahasiswa
- 📅 Jadwal Kuliah — list, pencarian, filter per hari, detail
- 📝 KRS (Kartu Rencana Studi) — list, filter semester, detail, total SKS
- 🎓 Nilai / KHS — list, filter semester, detail, kalkulasi IPK otomatis
- 👤 Profil Mahasiswa + Logout
- ⏳ Loading indicator di semua pengambilan data
- ⚠️ Error handling (retry) jika koneksi/API gagal
- 🎨 Tema ungu & putih sesuai identitas Universitas Aisyah Pringsewu

## Struktur Project

```
lib/
├── main.dart                  # Entry point + AuthGate (cek status login)
├── firebase_options.dart      # PLACEHOLDER — akan di-generate ulang oleh flutterfire configure
├── theme/app_theme.dart       # Warna & tema ungu-putih
├── models/                    # Model data: Mahasiswa, Jadwal, Krs, Nilai
├── services/
│   ├── auth_service.dart      # Login/logout via Firebase Auth
│   └── firestore_service.dart # Semua query data (API) ke Firestore
├── widgets/                   # Loading, error state, empty state, search/filter bar
└── screens/
    ├── login_screen.dart
    ├── main_screen.dart       # Bottom navigation host
    ├── dashboard_screen.dart
    ├── jadwal/                # List + detail
    ├── krs/                   # List + detail
    ├── nilai/                 # List + detail
    └── profil/
```

## Setup & Menjalankan Project

### 1. Install Flutter SDK
Kalau belum ada, download di https://docs.flutter.dev/get-started/install
Cek instalasi: `flutter doctor`

### 2. Extract project & install dependency
```bash
cd siakad_aisyah
flutter pub get
```

### 3. Setup Firebase (WAJIB — API belum berfungsi tanpa ini)

1. Buka https://console.firebase.google.com → **Buat project baru** (misal: `siakad-aisyah`)
2. Install FlutterFire CLI (sekali saja, di komputer kamu):
   ```bash
   dart pub global activate flutterfire_cli
   ```
3. Di dalam folder project, jalankan:
   ```bash
   flutterfire configure
   ```
   Pilih project Firebase yang barusan dibuat, pilih platform **Android** (dan iOS kalau perlu).
   Perintah ini akan **otomatis generate ulang** `lib/firebase_options.dart` dan
   file `google-services.json` — jadi file placeholder yang sudah ada nanti tertimpa otomatis, aman.

4. Aktifkan **Authentication**:
   - Firebase Console → Authentication → Sign-in method → aktifkan **Email/Password**
   - Tambah user manual: Authentication → Users → Add user (isi email & password untuk login demo)
   - **Catat UID user tersebut** — dipakai di step berikutnya

5. Aktifkan **Firestore Database**:
   - Firebase Console → Firestore Database → Create database → mode **Test** (untuk development)
   - Buat 4 koleksi: `mahasiswa`, `jadwal`, `krs`, `nilai`
   - Isi data dummy sesuai contoh di file **`firestore_seed_data.md`**
   - Untuk dokumen di koleksi `mahasiswa`, **Document ID harus sama dengan UID** user Firebase Auth di step 4

### 4. Jalankan aplikasi
```bash
flutter run
```

## API yang Digunakan

Aplikasi ini menggunakan **Firebase (Firestore + Authentication)** sebagai backend/API:
- **Firebase Authentication** → proses login mahasiswa
- **Cloud Firestore** (realtime database berbasis REST/gRPC API) → menyimpan & mengambil data
  mahasiswa, jadwal kuliah, KRS, dan nilai secara real-time menggunakan `StreamBuilder`

## Catatan Pengumpulan Tugas

Sesuai ketentuan soal UAS, jangan lupa siapkan juga:
- Screenshot tampilan aplikasi (tiap halaman)
- Link repository GitHub (push project ini ke GitHub, lalu share link-nya)
- Laporan singkat (judul, tujuan, API yang digunakan, fitur, screenshot, kesimpulan)

Kalau butuh dibuatin draft laporannya dalam Word (.docx), tinggal bilang aja ya.
