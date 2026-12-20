# Literasi Minang — Peta Literasi Budaya Minangkabau

Website literasi budaya Sumatera Barat. Pengunjung menjelajahi peta interaktif 19 kabupaten/kota, membaca sejarah, budaya, wisata, dan kuliner tiap daerah, bertanya kepada asisten AI yang menjawab berdasarkan korpus lokal, lalu mengumpulkan stempel "paspor" dengan menyelesaikan kuis.

## Daftar isi

- [Literasi Minang — Peta Literasi Budaya Minangkabau](#literasi-minang--peta-literasi-budaya-minangkabau)
  - [Daftar isi](#daftar-isi)
  - [Fitur](#fitur)
  - [Status pengembangan](#status-pengembangan)
  - [Teknologi](#teknologi)
  - [Prasyarat](#prasyarat)
  - [Memulai](#memulai)
    - [Tanpa Docker](#tanpa-docker)
  - [Variabel lingkungan](#variabel-lingkungan)
  - [Perintah npm](#perintah-npm)
  - [Struktur proyek](#struktur-proyek)
  - [Database](#database)
  - [Endpoint API](#endpoint-api)
  - [Cara kerja AI](#cara-kerja-ai)
  - [Editor pin peta](#editor-pin-peta)
  - [Pengujian](#pengujian)
  - [Deployment](#deployment)
  - [Sumber aset dan lisensi](#sumber-aset-dan-lisensi)

## Fitur

- **Peta interaktif.** Batas 12 kabupaten dan 7 kota di Sumatera Barat digambar dari GeoJSON dengan MapLibre GL. Peta detail tiap daerah menampilkan pin tempat.
- **Halaman daerah dan tempat.** Profil daerah, daftar tempat dengan filter kategori (wisata, budaya, kuliner, masjid), serta halaman detail tempat.
- **Pencarian.** Mencari daerah dan tempat berdasarkan kata kunci.
- **Ringkasan AI** dalam tiga mode: *30 detik*, *Umum*, dan *Untuk SMP*, lengkap dengan daftar sumber.
- **Tanya AI.** Jawaban dialirkan lewat Server-Sent Events. Konteks diambil dari korpus di database, sitasi hanya ditampilkan jika korpus cukup relevan.
- **Kuis dan paspor.** Soal pilihan ganda per kota. Skor minimal lulus (bawaan 80) memberi stempel yang tersimpan per pengunjung.
- **Fakta acak** pada layar pembuka.
- **Editor pin.** Pin buatan pengelola disimpan di MySQL/MariaDB dan terlihat oleh semua pengunjung (lihat [Editor pin peta](#editor-pin-peta)).
- **Text-to-speech** lewat Web Speech API milik browser.

## Status pengembangan

Proyek ini masih berkembang. Hal yang perlu diketahui sebelum memakainya:

- **Konten lengkap baru tersedia untuk 7 kota**: Padang, Bukittinggi, Padang Panjang, Pariaman, Payakumbuh, Sawahlunto, dan Kota Solok. Kuis (70 soal) dan korpus AI hanya mencakup kota-kota itu. Dua belas kabupaten sudah tampil di peta dan daftar, tetapi belum punya data di database.
- **Halaman Rute** (`/rute`) baru berupa kerangka: ada `+page.server.js` dan pipeline `planRoute`, tetapi belum ada halaman `+page.svelte`, endpoint API, maupun `routesRepo`.
- **Penampil model 3D** (`ModelViewer.svelte`) masih placeholder, dan `static/models/` kosong.
- **`npm run db:ingest`** masih kerangka. Skrip belum membaca korpus maupun menulis ke database.
- **Data sementara disimpan di memori server**: sesi kuis, data pengunjung, cache AI, dan rate limiter. Semuanya hilang saat server restart dan tidak dibagi antar-instance. Stempel paspor tersimpan di database.
- `AI/pipelines/makeQuiz.js` kosong, sedangkan implementasi `runMakeQuizPipeline` berada di `makeQuiz.test.js`. Kuis yang berjalan sekarang mengambil soal dari tabel `soal`, bukan dihasilkan AI.

## Teknologi

| Lapisan | Teknologi |
| --- | --- |
| Framework | SvelteKit 3 + Svelte 5, `adapter-node` |
| Gaya | Tailwind CSS 4 |
| Peta | MapLibre GL, GeoJSON per kabupaten/kota |
| Database | MariaDB 11.4 / MySQL 8 lewat `mysql2` |
| AI | Google Gemini lewat `@google/genai` |
| Keamanan konten | `isomorphic-dompurify`, `marked` untuk Markdown |
| Pengujian | Vitest dan skrip Node (`node:assert`) |
| Kontainer | Docker, Docker Compose |

> SvelteKit 3 tidak lagi mendukung `svelte.config.js`. Seluruh konfigurasi ada di `vite.config.js`, rute berada di `src/router` (bukan `src/routes`), dan alias `$lib` diganti subpath import `#lib/*` yang diatur di `package.json`.

## Prasyarat

- Node.js 22 (sesuai `Dockerfile`)
- npm
- Docker dan Docker Compose, untuk menjalankan database lokal
- API key Google Gemini, jika ingin memakai fitur AI

## Memulai

1. **Siapkan environment.**

   ```sh
   cp .env.example .env
   ```

   Ganti semua nilai `CHANGE_ME` di `.env`, lalu isi `AI_API_KEY`. Pastikan `DATABASE_URL` memakai user, kata sandi, dan port yang sama dengan `MARIADB_USER`, `MARIADB_PASSWORD`, dan `DB_PORT`. Contoh:

   ```env
   DATABASE_URL=mysql://literasi:KATA_SANDI_ANDA@127.0.0.1:3307/sumbar_kota
   ```

2. **Jalankan database.**

   ```sh
   docker compose up -d --wait mariadb
   ```

   Saat volume dibuat pertama kali, Compose otomatis mengimpor skema, data referensi, data tujuh kota, dan tabel `map_pins`. Database tersedia di `127.0.0.1:3307` dengan nama `sumbar_kota`. Skrip impor tidak dijalankan ulang pada start berikutnya. Untuk mengulang dari nol: `docker compose down -v`.

3. **Pasang dependensi dan jalankan aplikasi.**

   ```sh
   npm install
   npm run dev
   ```

   Buka alamat yang ditampilkan Vite (biasanya <http://localhost:5173>). Halaman utama mengarahkan ke `/peta`.

### Tanpa Docker

Jika memakai MySQL/MariaDB sendiri, impor data dari folder `src/database/database_sumbar/`, lalu jalankan migrasi tabel pin:

```sh
cd src/database/database_sumbar
mysql -u root -p < import_all.sql      # di MariaDB/XAMPP: gunakan `mariadb`
cd ../../..
npm run db:migrate
```

> `00_schema.sql` menghapus tabel lama saat dijalankan ulang. Jangan mengimpornya ke database yang berisi data penting.

## Variabel lingkungan

Semua variabel dibaca dari `.env` (lihat `.env.example`).

| Variabel | Fungsi | Bawaan |
| --- | --- | --- |
| `DATABASE_URL` | URL koneksi, format `mysql://user:sandi@host:port/database`. **Wajib.** Aplikasi gagal start tanpa nilai ini. | — |
| `MARIADB_ROOT_PASSWORD`, `MARIADB_USER`, `MARIADB_PASSWORD` | Kredensial kontainer MariaDB di `docker-compose.yml`. | — |
| `DB_PORT` | Port database di host (hanya di-bind ke `127.0.0.1`). | `3307` |
| `PIN_EDITOR_PASSWORD` | Kata sandi editor pin. Gunakan kata sandi acak yang panjang (disarankan minimal 32 karakter) dan jangan di-commit. | kosong |
| `AI_PROVIDER` | Penyedia AI. Saat ini hanya `gemini`. | `gemini` |
| `AI_MODEL` | Nama model Gemini. Pastikan model tersedia untuk API key Anda. | lihat catatan |
| `AI_API_KEY` | API key Gemini. | — |
| `AI_MAX_TOKENS` | Batas token keluaran. | `1024` |
| `AI_CORPUS_THRESHOLD` | Ambang relevansi korpus (0–1). | `0.72` |
| `PUBLIC_APP_NAME` | Nama aplikasi. | `Literasi Minang` |
| `RATE_LIMIT_MAX` | Maksimum permintaan API per jendela, per pengunjung dan path. | `60` |
| `RATE_LIMIT_WINDOW_MS` | Lebar jendela rate limit (ms). | `60000` |
| `QUIZ_QUESTION_COUNT` | Jumlah soal per sesi kuis. | `5` |
| `QUIZ_PASS_SCORE` | Nilai minimal (0–100) untuk lulus dan mendapat stempel. | `80` |

> Nilai `AI_MODEL` di `.env.example` dan nilai cadangan di `src/configurate/env.js` berbeda. Periksa dan sesuaikan dengan model yang benar-benar tersedia.

## Perintah npm

| Perintah | Fungsi |
| --- | --- |
| `npm run dev` | Server pengembangan Vite |
| `npm run build` | Build produksi (hasil di `build/`) |
| `npm run preview` | Pratinjau hasil build |
| `npm run check` | `svelte-kit sync` |
| `npm run lint` | ESLint |
| `npm run format` | Prettier |
| `npm run db:migrate` | Menjalankan migrasi di `src/database/schema/` |
| `npm run db:ingest` | Ingest korpus (masih kerangka) |

## Struktur proyek

```
.
├── scripts/                    # migrate.js, ingest-corpus.js
├── static/                     # background, logo, rumah-gadang.png, foto/, models/
├── src/
│   ├── router/                 # Rute SvelteKit (halaman + endpoint /api)
│   │   ├── peta/               # /peta, /peta/[daerah], /peta/[daerah]/[tempat]
│   │   ├── kuis/               # /kuis
│   │   ├── rute/               # /rute (belum selesai)
│   │   └── api/                # ai, cari, fakta, kuis, paspor, peta/pins
│   ├── API/                    # handlers, services, validators, middleware, errors
│   ├── AI/                     # client Gemini, pipelines, prompts, rag, guards, modes
│   ├── database/
│   │   ├── database_sumbar/    # SQL skema + data 7 kota (lihat README di dalamnya)
│   │   ├── schema/             # migrasi (001_map_pins.sql)
│   │   └── repositories/       # akses data (regions, places, quiz, stamps, corpus, ...)
│   ├── configurate/            # env, app, ai, database
│   ├── shared/                 # kode yang dipakai server dan klien (jenis pin)
│   ├── front-end/              # komponen Svelte, state, services, utils, aset
│   │   └── assets/             # GeoJSON, logo daerah, ikon kategori
│   └── hooks.server.js         # cookie pengunjung + rate limit untuk /api/*
├── docker-compose.yml          # layanan database (mariadb)
├── Dockerfile                  # image aplikasi (multi-stage, Node 22)
└── vite.config.js              # konfigurasi Vite + SvelteKit + Tailwind
```

## Database

Satu database, `sumbar_kota`, untuk MySQL 8 atau MariaDB 10.5+. Isinya:

- **Konten dan kuis:** `kota`, `kota_profil`, `julukan`, `konten` (sejarah, budaya, wisata, makanan, fakta; mendukung pencarian FULLTEXT), `sumber`, `soal`, `opsi_jawaban`, dan tabel hasil `percobaan_kuis` serta `jawaban_peserta`.
- **Paspor:** `stempel`.
- **Pin peta:** `map_pins`, dibuat oleh `src/database/schema/001_map_pins.sql`.

Setelah impor, jumlah baris: kota 7 · kota_profil 29 · julukan 15 · konten 132 · sumber 42 · soal 70 · opsi_jawaban 280. Detail tabel dan contoh query ada di [`src/database/database_sumbar/README.md`](src/database/database_sumbar/README.md) dan `query_contoh.sql`.

## Endpoint API

Semua endpoint `/api/*` dikenai rate limit per pengunjung dan path. Kesalahan dikembalikan sebagai `{ "error": { "code", "message" } }`.

| Metode | Path | Fungsi |
| --- | --- | --- |
| GET | `/api/cari?q=` | Cari daerah dan tempat |
| GET | `/api/fakta` | Satu fakta acak |
| POST | `/api/ai/ringkasan` | Ringkasan daerah. Body: `{ regionSlug, mode }` |
| POST | `/api/ai/tanya` | Tanya AI (SSE). Body: `{ question, regionSlug? }` |
| POST | `/api/ai/kuis` | Membuat sesi kuis. Body: `{ regionSlug }` |
| POST | `/api/kuis/jawab` | Mengirim jawaban. Body: `{ sessionId, answers: [{ questionId, answer }] }` |
| GET | `/api/paspor` | Daftar stempel pengunjung |
| GET | `/api/peta/pins` | Daftar pin |
| POST | `/api/peta/pins/auth` | Memeriksa kata sandi editor |
| POST | `/api/peta/pins` | Menambah pin (perlu otorisasi editor) |
| PUT / DELETE | `/api/peta/pins/[id]` | Mengubah / menghapus pin (perlu otorisasi editor) |

Event SSE dari `/api/ai/tanya`: `token` (potongan teks), `sources` (sitasi), `done`, dan `error`.

## Cara kerja AI

1. **Retrieval.** Pertanyaan dicocokkan ke tabel `konten` dengan pencarian FULLTEXT MySQL (`MATCH ... AGAINST`), opsional dibatasi ke satu daerah. Delapan hasil teratas dipakai sebagai konteks.
2. **Guard.** `hasSufficientContext` memeriksa apakah ada potongan dengan skor ≥ `AI_CORPUS_THRESHOLD`. Skor dinormalkan terhadap hasil terbaik, sehingga hasil teratas selalu bernilai 1,0. Dalam praktik, ambang ini berarti "ada minimal satu kecocokan", bukan ukuran kemiripan semantik.
3. **Tanya AI.** Jika korpus cukup, konteks dikirim ke Gemini dan sumber ditampilkan. Jika tidak, Gemini tetap menjawab dari pengetahuan umum **tanpa** menampilkan sumber, dan prompt melarangnya mengklaim jawaban berasal dari database.
4. **Ringkasan.** Jika korpus tidak cukup, endpoint mengembalikan pesan bahwa sumber terpercaya belum ditemukan, tanpa memanggil Gemini. Hasilnya di-cache di memori per kombinasi daerah dan mode.

## Editor pin peta

Pin buatan editor tersimpan di tabel `map_pins`. Jenis ikon: wisata, sejarah, museum, masjid, kuliner, arsitektur, tradisi, pendidikan, dan kesehatan.

1. Buka halaman peta atau detail kabupaten/kota, lalu tekan <kbd>Ctrl</kbd> + <kbd>'</kbd> untuk membuka atau menutup panel **Kelola pin**.
2. Pilih **Tambah pin**, klik lokasi di peta, isi nama, jenis ikon, dan kabupaten/kota, lalu simpan. Pin dapat digeser atau dihapus dari editor.

Aturan akses:

- **Development** (`npm run dev`) dengan `PIN_EDITOR_PASSWORD` kosong: editor terbuka tanpa sandi, tetapi hanya dari localhost.
- **Selain development**, atau jika `PIN_EDITOR_PASSWORD` terisi: editor memerlukan kata sandi yang dikirim sebagai `Bearer` token.
- Semua permintaan tulis juga harus berasal dari origin yang sama dengan aplikasi.

Pin tempat yang bersifat tetap (dengan halaman detail) didefinisikan di `src/database/repositories/places.js`. Panduannya ada di [`src/front-end/assets/map/HOW.md`](src/front-end/assets/map/HOW.md). Panduan mengganti warna wilayah ada di [`src/front-end/components/peta/CONTEN.md`](src/front-end/components/peta/CONTEN.md).

## Pengujian

Tes unit memakai Vitest:

```sh
DATABASE_URL=mysql://user:sandi@127.0.0.1:3307/sumbar_kota npx vitest run
```

`DATABASE_URL` perlu diisi karena sebagian modul memeriksanya saat di-import. Dengan nilai itu, tes di `errors`, `pinEditor`, dan `mapPin` lulus. `makeQuiz.test.js` dan `quizService.test.js` saat ini gagal dengan pesan "No test suite found" karena belum berisi blok `describe`/`it`.

Skrip pengujian Node di root (tidak memerlukan database):

```sh
node test-ai-utils.js
node test-guards.js
node test-quiz-validator.js
```

`node test-gemini.js` mencoba memanggil Gemini sungguhan dan memerlukan `AI_API_KEY`.

## Deployment

`Dockerfile` membangun aplikasi dalam dua tahap dan menjalankan `node build/index.js` di port 3000. `docker-compose.yml` hanya mendefinisikan database, bukan aplikasi.

Hal yang perlu diperhatikan:

- Isi `DATABASE_URL`, `PIN_EDITOR_PASSWORD`, dan `AI_API_KEY` lewat variabel lingkungan server. Host database di `DATABASE_URL` harus terjangkau dari dalam kontainer aplikasi.
- Ganti semua kredensial bawaan.
- Karena memakai `adapter-node`, set variabel `ORIGIN` (misalnya `https://situs-anda.id`) jika berada di belakang reverse proxy. Pemeriksaan origin pada editor pin membandingkan header `Origin` dengan URL permintaan.
- Rate limiter, sesi kuis, dan cache AI berada di memori. Untuk lebih dari satu instance, pindahkan ke penyimpanan bersama seperti Redis atau database.

## Sumber aset dan lisensi

- Batas wilayah GeoJSON: [mahendrayudha/indonesia-geojson](https://github.com/mahendrayudha/indonesia-geojson/blob/main/Sumatera%20Barat/Kabupaten-Kota).
- Ikon kategori: lihat `src/front-end/assets/icon/LISENSI.md`.
- Koordinat tempat bersumber dari OpenStreetMap, dengan tautan tertera pada tiap entri di `places.js`.
- Lisensi kode proyek ini belum ditentukan. Tambahkan berkas `LICENSE` sebelum dipublikasikan.
