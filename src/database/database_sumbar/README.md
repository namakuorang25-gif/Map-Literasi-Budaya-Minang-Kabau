# Database `sumbar_kota` — 7 Kota di Sumatera Barat

Database ini berisi sejarah, budaya, wisata, makanan, fakta menarik, sumber, dan 70
soal kuis untuk Padang Panjang, Bukittinggi, Solok, Pariaman, Payakumbuh,
Sawahlunto, dan Padang.

Target: MySQL 8 / MariaDB 10.5+. Satu database: `sumbar_kota`.

## File

| File | Fungsi |
| --- | --- |
| `00_schema.sql` | Membuat database, tabel, dan view. Menghapus data lama saat dijalankan ulang. |
| `01_referensi.sql` | Mengisi level kesulitan dan pengetahuan. |
| File kota | Memuat seluruh data per kota; aman dijalankan ulang. |
| `import_all.sql` | Menjalankan seluruh skrip di atas secara berurutan. |
| `query_contoh.sql` | Contoh query dan penyimpanan skor peserta. |

## Menjalankan

Untuk menyiapkan database beserta data awal melalui Docker Compose, dari root proyek
salin `.env.example` menjadi `.env`, pastikan Docker berjalan, lalu jalankan
`docker compose up --build`. Skema dan seed SQL hanya dijalankan saat volume database
pertama kali dibuat. Untuk mengimpor manual:

```sh
mysql -u root -p < import_all.sql
```

Perintah tersebut harus dijalankan di folder ini karena `import_all.sql` menggunakan
`SOURCE` dengan path relatif. Di MariaDB/XAMPP, gunakan `mariadb` sebagai pengganti
`mysql`.

Untuk menyiapkan hanya data kota, jalankan `00_schema.sql`, `01_referensi.sql`, lalu
file kota yang diperlukan.

## Struktur tabel

- `kota` menjadi induk semua tabel; saat ini berisi tujuh kota.
- `kota_profil` dan `julukan` menyimpan profil singkat.
- `konten` menyimpan sejarah, budaya, wisata, makanan, dan fakta; mendukung pencarian
  FULLTEXT.
- `sumber` menyimpan referensi.
- `soal` dan `opsi_jawaban` menyimpan 70 soal dan 280 opsi.
- `percobaan_kuis` dan `jawaban_peserta` menyimpan hasil kuis; `v_hasil_kuis`
  menghitung nilai dan level pengetahuan.
- `stempel` menyimpan penghargaan peserta.
- `v_soal_lengkap` menyajikan soal dan keempat opsinya dalam satu baris.

Pin peta disimpan terpisah di tabel `map_pins`, dibuat dari
`src/database/schema/001_map_pins.sql`. Docker Compose menjalankan migrasi itu setelah
seed kota. Jika database dibuat manual, jalankan `npm run db:migrate` dengan
`DATABASE_URL` yang menunjuk ke database `sumbar_kota`.

Jumlah baris setelah impor: kota 7 · kota_profil 29 · julukan 15 · konten 132 ·
sumber 42 · soal 70 · opsi_jawaban 280.
