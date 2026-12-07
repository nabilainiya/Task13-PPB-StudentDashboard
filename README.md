# Student Dashboard

## Deskripsi Proyek

Student Dashboard merupakan aplikasi berbasis mobile yang dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Aplikasi ini dirancang untuk menyediakan tampilan dashboard mahasiswa yang memudahkan pengguna dalam mengakses informasi akademik serta beberapa fitur pendukung aktivitas perkuliahan.

Aplikasi ini memiliki antarmuka yang sederhana dan mudah digunakan dengan dominasi warna ungu dan lavender.

## Fitur Aplikasi

Berikut merupakan fitur-fitur yang tersedia dalam aplikasi Student Dashboard:

1. **Home Dashboard**
   - Menampilkan sapaan kepada pengguna.
   - Menampilkan informasi profil mahasiswa.
   - Menampilkan fitur penghitung angka (counter).
   - Menyediakan akses cepat ke berbagai menu pembelajaran.
   - Menampilkan informasi notifikasi.

2. **Student Profile**
   - Menampilkan informasi mahasiswa.
   - Menampilkan nama, NIM, program studi, dan kelas.
   - Menyediakan fitur untuk mengubah informasi profil.
   - Menyediakan fitur favorit pada kartu mahasiswa.

3. **Courses**
   - Menampilkan daftar mata kuliah.
   - Menampilkan informasi setiap mata kuliah.
   - Menyediakan halaman detail mata kuliah.

4. **Learning Materials**
   - Menampilkan daftar materi pembelajaran.

5. **Assignments**
   - Menampilkan daftar tugas perkuliahan.

6. **Grades**
   - Menampilkan informasi nilai mahasiswa.

7. **Counter**
   - Menambah angka menggunakan tombol (+).
   - Mengurangi angka menggunakan tombol (-).
   - Mengembalikan angka ke nilai awal menggunakan tombol reset.

## Teknologi yang Digunakan

- **Flutter** – Framework untuk pengembangan aplikasi mobile.
- **Dart** – Bahasa pemrograman yang digunakan.
- **Material UI** – Komponen antarmuka aplikasi.
- **Visual Studio Code / Android Studio** – Lingkungan pengembangan aplikasi.
- **Android Emulator** – Digunakan untuk menjalankan dan menguji aplikasi.

## Struktur Folder

```text
Task13-PPB-StudentDashboard/
│
├── lib/
│   └── main.dart
│
├── test/
│   └── widget_test.dart
│
├── android/
├── ios/
├── web/
│
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Aplikasi

Pastikan Flutter dan Dart sudah terpasang pada perangkat.

1. Clone repository:

   ```bash
   git clone https://github.com/nabilainiya/Task13-PPB-StudentDashboard
   ```

2. Masuk ke direktori proyek:

   ```bash
   cd Task13-PPB-StudentDashboard
   ```

3. Unduh seluruh dependency:

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi:

   ```bash
   flutter run
   ```

## Catatan

Aplikasi ini merupakan tugas dalam pengembangan aplikasi mobile menggunakan Flutter. Informasi mata kuliah, materi, tugas, nilai, dan profil yang ditampilkan masih menggunakan data contoh (*dummy data*).

---

**Dikembangkan sebagai bagian dari tugas mata kuliah Pemrograman Perangkat Bergerak (PPB).**
