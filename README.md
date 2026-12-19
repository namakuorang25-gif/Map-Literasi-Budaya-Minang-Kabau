# Map-Literasi-Budaya-Minang-Kabau
Website Literasi Minang dengan fitur peta, informasi budaya, dan kuis.

## Editor pin peta

Pin yang dibuat melalui editor disimpan di MySQL dan tampil untuk semua pengunjung.

1. Atur `DATABASE_URL` dan `PIN_EDITOR_PASSWORD` di lingkungan server. Gunakan kata
   sandi acak yang panjang (minimal 32 karakter) dan jangan masukkan nilainya ke Git.
2. Salin `.env.example` menjadi `.env`, lalu jalankan MySQL lokal dari
   `docker-compose.yml` dengan `docker compose up -d --wait db`. Migrasikan skema
   dengan:

   ```sh
   DATABASE_URL=mysql://literasi:literasi@127.0.0.1:3306/literasi_minang npm run db:migrate
   ```

   Untuk `npm run dev`, gunakan host `127.0.0.1`; dalam container aplikasi, gunakan
   host `db`. Ganti kredensial bawaan sebelum deployment publik.
3. Buka halaman peta, pilih **Kelola pin**, lalu masuk dengan kata sandi admin.
4. Pilih **Tambah pin**, klik lokasi di peta, lengkapi nama, ikon kategori, dan
   kabupaten/kota, kemudian simpan. Ikon mencakup wisata, sejarah, museum, masjid,
   kuliner, arsitektur, tradisi, pendidikan, dan kesehatan. Pin buatan dapat digeser
   langsung atau dihapus dari editor.

Panel **Kelola pin** juga dapat dibuka atau ditutup dengan `Ctrl + '` (tombol tanda
kutip). Header **Literasi Minang** beserta logo berada di atas daftar daerah dan
tidak ikut bergulir.

Jika database atau kata sandi editor belum dikonfigurasi, editor akan menampilkan
pesan kesalahan dan tidak menyimpan perubahan.
