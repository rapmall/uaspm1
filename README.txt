APLIKASI INVENTARIS TOKO KEMEJA WANITA
========================================

Deskripsi
---------
Aplikasi Flutter untuk mengelola inventaris toko kemeja wanita dengan fitur CRUD lengkap. Aplikasi ini menggunakan Provider untuk state management dan dapat terhubung dengan backend Supabase.

Fitur Utama
-----------
1. CRUD (Create, Read, Update, Delete) produk
2. Validasi form input
3. Tampilan daftar produk dengan card yang menarik
4. Detail produk dengan navigasi
5. Notifikasi popup/snackbar
6. Loading indicator
7. Error handling

Teknologi yang Digunakan
------------------------
- Flutter SDK
- Dart
- Provider (State Management)
- HTTP Client (untuk API)
- Supabase (Backend)

Struktur Proyek
---------------
lib/
├── main.dart                    # Entry point aplikasi
├── models/
│   └── product.dart            # Model data produk
├── providers/
│   └── product_provider.dart   # State management
├── services/
│   └── api_service.dart        # Service untuk komunikasi API
├── screens/
│   ├── home_screen.dart        # Halaman utama
│   ├── product_list_screen.dart # Daftar produk
│   ├── add_edit_product_screen.dart # Form tambah/edit
│   └── product_detail_screen.dart # Detail produk
└── widgets/
    ├── product_card.dart       # Widget card produk
    └── loading_indicator.dart  # Widget loading

Warna Tema
----------
- Primary: Purple
- Secondary: Deep Purple
- Background: Gradient Purple -> Deep Purple
- Text: White dan Purple

Setup dan Instalasi
-------------------
1. Pastikan Flutter terinstal
2. Clone/buat project
3. Tambahkan dependency di pubspec.yaml:
   - provider: ^6.0.0
   - http: ^0.13.0
4. Run `flutter pub get`
5. Konfigurasi Supabase:
   - Buat project di Supabase
   - Dapatkan API Key dan URL
   - Update di api_service.dart
6. Buat tabel 'products' di Supabase:
7. Run aplikasi: `flutter run`

Cara Menggunakan
----------------
1. Buka aplikasi
2. Tekan "Mulai Kelola Inventaris"
3. Tekan "+" untuk tambah produk
4. Isi form dengan valid
5. Simpan produk
6. Untuk edit/hapus, tekan produk di list

Fitur Validasi
--------------
1. Nama wajib diisi
2. Deskripsi wajib diisi
3. Harga harus angka
4. Stok harus angka
5. Kategori wajib dipilih

Backend Configuration
---------------------
Untuk menggunakan Supabase:
1. Ganti 'your-supabase-url' dengan URL Supabase Anda
2. Ganti 'your-supabase-anon-key' dengan anon key Anda
3. Pastikan CORS diaktifkan untuk domain aplikasi

Untuk development tanpa backend:
- Aplikasi akan menampilkan data dummy jika API gagal

Testing
-------
- Unit test: `flutter test`
- Integration test: `flutter drive`

Troubleshooting
---------------
1. Jika API gagal, pastikan internet tersedia
2. Periksa API key dan URL Supabase
3. Pastikan tabel 'products' sudah dibuat
4. Untuk error build, coba `flutter clean`

Kontribusi
----------
Dikembangkan dengan ❤️ menggunakan Flutter dan Dart.

Versi
-----
1.0.0 - Initial Release

by Muhammad Akmal Rafi
