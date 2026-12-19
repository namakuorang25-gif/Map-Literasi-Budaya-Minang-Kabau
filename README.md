# Map-Literasi-Budaya-Minang-Kabau

Website literasi budaya Sumatera Barat dengan peta, informasi daerah, dan kuis.

## Menjalankan aplikasi dan database

1. Salin `.env.example` menjadi `.env` dan sesuaikan kredensial bila perlu.
2. Pastikan Docker Desktop berjalan.
3. Jalankan `docker compose up --build`.

Compose menjalankan MariaDB dan mengimpor skema beserta data kota saat volume database
pertama kali dibuat. Aplikasi di dalam Docker otomatis menggunakan host database `db`;
untuk menjalankan aplikasi langsung di komputer, `DATABASE_URL` pada `.env` memakai
`localhost`. File SQL dan cara impor manual tersedia di
[`src/database/database_sumbar/README.md`](./src/database/database_sumbar/README.md).
