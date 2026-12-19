# Database `sumbar_kota` — 7 Kota di Sumatera Barat

Isi: sejarah, budaya, wisata, makanan, fakta menarik, sumber, dan 70 soal kuis (A–D, level kesulitan 1–4)
untuk Padang Panjang, Bukittinggi, Solok, Pariaman, Payakumbuh, Sawahlunto, dan Padang.
Datanya sama persis dengan dokumen `Mengenal_7_Kota_Sumatera_Barat.docx`.

Target: MySQL 8 / MariaDB 10.5+ (sudah diuji di MariaDB 10.11). Satu database: `sumbar_kota`.

## File

| File                                                                                                                   | Fungsi                                                                             |
| ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| `00_schema.sql`                                                                                                        | Membuat database, tabel, dan view. **Menghapus tabel lama** lalu membuatnya ulang. |
| `01_referensi.sql`                                                                                                     | Level kesulitan (1–4) dan level pengetahuan (1–4)                                  |
| `padang_panjang.sql`, `bukittinggi.sql`, `solok.sql`, `pariaman.sql`, `payakumbuh.sql`, `sawahlunto.sql`, `padang.sql` | Seluruh data satu kota. Aman dijalankan ulang (data lama kota itu dihapus dulu).   |
| `import_all.sql`                                                                                                       | Menjalankan semua file di atas berurutan                                           |
| `query_contoh.sql`                                                                                                     | Contoh query dan cara menyimpan skor peserta                                       |

## Cara pakai di VS Code

1. Pasang MySQL atau MariaDB (mis. lewat XAMPP) dan pastikan servernya berjalan.
2. Buka folder ini di VS Code, lalu buka terminal (Ctrl+`).
3. Impor semuanya sekaligus:
   ```
   mysql -u root -p < import_all.sql
   ```
   (di MariaDB/XAMPP bisa `mariadb -u root -p < import_all.sql`).
   Perintah ini harus dijalankan di dalam folder ini karena memakai `SOURCE` dengan path relatif.
4. Untuk melihat/menjalankan query dari dalam VS Code, pasang ekstensi **SQLTools** + **SQLTools MySQL/MariaDB**, buat koneksi ke database `sumbar_kota`, lalu buka `query_contoh.sql`.

Untuk menyiapkan database beserta data awal melalui Docker Compose, lihat petunjuk di
[`README.md`](../../../README.md). File inisialisasi Compose hanya dijalankan saat volume
MariaDB masih kosong.

Mau mengisi satu kota saja? Jalankan `00_schema.sql`, `01_referensi.sql`, lalu file kotanya (misalnya `padang.sql`).
Urutan file kota bebas karena setiap kota punya `id` tetap (1–7).

## Struktur tabel

- `kota` (7 baris) → induk semua tabel
- `kota_profil` (profil singkat, 1 baris per atribut) dan `julukan` (1 baris per julukan)
- `konten` (1 baris per paragraf/butir; kolom `kategori`: sejarah, budaya, wisata, makanan, fakta; ada pencarian FULLTEXT)
- `sumber` (1 baris per sumber)
- `soal` (70) dan `opsi_jawaban` (280, 4 per soal); kunci ada di `soal.jawaban_benar`
- `percobaan_kuis` dan `jawaban_peserta` untuk menyimpan skor; `v_hasil_kuis` menghitung
  Nilai = benar ÷ total × 100 dan memetakannya ke level pengetahuan
- `stempel` untuk penghargaan peserta, serta `rute` dan `rute_titik` untuk menyimpan rute kota
- `v_soal_lengkap`: soal dan keempat opsinya dalam satu baris

Jumlah baris setelah impor: kota 7 · kota_profil 29 · julukan 15 · konten 132 · sumber 42 · soal 70 · opsi_jawaban 280.
