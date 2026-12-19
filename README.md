# Map-Literasi-Budaya-Minang-Kabau

Website literasi budaya Sumatera Barat dengan peta, informasi daerah, dan kuis.

## Menjalankan aplikasi dan database

1. Salin `.env.example` menjadi `.env`. Sesuaikan kredensial database dan API AI bila
   diperlukan.
2. Pastikan Docker Desktop berjalan, lalu jalankan:

   ```sh
   docker compose up --build
   ```

Compose menjalankan MariaDB pada port `3307` dan mengimpor data kota serta skema pin
peta saat volume database pertama kali dibuat. Aplikasi di dalam Docker menggunakan
host database `db`; untuk menjalankan aplikasi langsung di komputer, `DATABASE_URL`
di `.env` memakai host `127.0.0.1:3307`. Jangan ubah nama database `sumbar_kota`
tanpa menyesuaikan skrip skema.

File SQL dan cara impor manual tersedia di
[`src/database/database_sumbar/README.md`](./src/database/database_sumbar/README.md).

## Editor pin peta

Pin yang dibuat melalui editor disimpan di MySQL/MariaDB dan tampil untuk semua
pengunjung. Atur `PIN_EDITOR_PASSWORD` dengan kata sandi acak minimal 32 karakter
sebelum mengaktifkan editor; jangan masukkan kata sandi ke Git atau log.

Buka halaman peta, pilih **Kelola pin**, lalu masuk dengan kata sandi admin. Pilih
**Tambah pin**, klik lokasi di peta, lengkapi nama, ikon kategori, dan kabupaten/kota,
kemudian simpan. Pin buatan dapat digeser langsung atau dihapus dari editor.
Kategori pin mencakup wisata, sejarah, museum, masjid, kuliner, arsitektur, tradisi,
pendidikan, dan kesehatan.

Panel **Kelola pin** juga dapat dibuka atau ditutup dengan `Ctrl + '` (tombol tanda
kutip). Header **Literasi Minang** beserta logo berada di atas daftar daerah dan
tidak ikut bergulir.
