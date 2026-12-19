# Map-Literasi-Budaya-Minang-Kabau
Website Literasi Minang dengan fitur peta, informasi budaya, dan kuis.

## Editor pin peta

Pin yang dibuat melalui editor disimpan di MySQL dan tampil untuk semua pengunjung.

1. Untuk penggunaan lokal dengan `npm run dev`, `PIN_EDITOR_PASSWORD` boleh
   dikosongkan. Editor tanpa sandi hanya diizinkan dari localhost selama mode
   development. Sebelum deployment, isi `DATABASE_URL` dan `PIN_EDITOR_PASSWORD`
   dengan kata sandi acak yang panjang (minimal 32 karakter); jangan masukkan nilainya
   ke Git.
2. Salin `.env.example` menjadi `.env`, lalu jalankan MySQL lokal dari
   `docker-compose.yml` dengan `docker compose up -d --wait db`. Migrasikan skema
   dengan:

   ```sh
   DATABASE_URL=mysql://literasi:literasi@127.0.0.1:3306/literasi_minang npm run db:migrate
   ```

   Untuk `npm run dev`, gunakan host `127.0.0.1`; dalam container aplikasi, gunakan
   host `db`. Ganti kredensial bawaan sebelum deployment publik.
3. Buka halaman peta atau detail kabupaten/kota, tekan `Ctrl + '` untuk membuka
   editor. Di development lokal editor dapat diaktifkan tanpa sandi; di deployment
   produksi, masuk dengan kata sandi admin.
4. Pilih **Tambah pin**, klik lokasi di peta, lengkapi nama, ikon kategori, dan
   kabupaten/kota, kemudian simpan. Ikon mencakup wisata, sejarah, museum, masjid,
   kuliner, arsitektur, tradisi, pendidikan, dan kesehatan. Pin buatan dapat digeser
   langsung atau dihapus dari editor.

Panel **Kelola pin** juga dapat dibuka atau ditutup dengan `Ctrl + '` (tombol tanda
kutip). Header **Literasi Minang** beserta logo berada di atas daftar daerah dan
tidak ikut bergulir.

Jika database atau kata sandi editor belum dikonfigurasi, editor akan menampilkan
pesan kesalahan dan tidak menyimpan perubahan.
