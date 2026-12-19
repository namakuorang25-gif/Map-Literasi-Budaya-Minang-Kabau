-- =====================================================================
-- solok.sql  |  Kota Solok  (kota_id = 3)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 3;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (3, 'solok', 'Kota Solok', 'Kota Beras di persimpangan Sumatera Barat');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (301, 3, 1, 'Julukan', 'Kota Beras (BERAS: Bersih, Elok, Rapi, Aman, Sejahtera) • misi “Kota Beras Serambi Madinah”'),
  (302, 3, 2, 'Pembentukan', '23 Maret 1956 (UU No. 8/1956; ditegaskan UU No. 58/2024) • diresmikan sebagai kotamadya 16 Desember 1970'),
  (303, 3, 3, 'Wilayah', '2 kecamatan (Lubuk Sikarah & Tanjung Harapan), 13 kelurahan, ±58 km², ±81 ribu jiwa (estimasi BPS 2025)'),
  (304, 3, 4, 'Letak', '±390 mdpl; 64 km dari Padang dan 71 km dari Bukittinggi');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (301, 3, 'Kota Beras (BERAS: Bersih, Elok, Rapi, Aman, Sejahtera)'),
  (302, 3, 'misi “Kota Beras Serambi Madinah”');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (3001, 3, 'sejarah', 1, NULL, 'Kota Solok dahulu hanyalah satu nagari, yaitu Nagari Solok di Kecamatan Kubung, Kabupaten Solok. Lokasinya di persimpangan jalan antarprovinsi dan antarkabupaten/kota. “Solok” sendiri berarti lembah.'),
  (3002, 3, 'sejarah', 2, NULL, 'Cita-cita menjadikan Nagari Solok sebuah kotamadya dirintis sejak 1946. Pada 6 Januari 1968 dibentuk Panitia Sepuluh untuk menyiapkan peresmiannya, dan pada 16 Desember 1970 Kota Solok diresmikan oleh Menteri Dalam Negeri Amir Mahmud.'),
  (3003, 3, 'sejarah', 3, NULL, 'Landasan hukum pembentukannya adalah UU No. 8 Tahun 1956 (tanggal pembentukan 23 Maret 1956), yang kini ditegaskan kembali oleh UU No. 58 Tahun 2024. Wilayah kota ini berbatasan dengan Kecamatan Kubung, X Koto Singkarak, X Koto Diateh, dan Bukik Sundi di Kabupaten Solok.');

-- ---------- konten: budaya (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (3101, 3, 'budaya', 1, NULL, 'Solok adalah daerah Minangkabau yang menjalankan sistem nagari. Ikon budayanya terkait padi: Bareh Solok (Beras Solok) telah mendapat sertifikat Indikasi Geografis dari pemerintah pusat.'),
  (3102, 3, 'budaya', 2, NULL, 'Salah satu tradisi yang masih dipertahankan adalah turun mandi bayi: bayi yang baru lahir beberapa hari dibawa ke sungai terdekat, lalu keluarga makan bersama di rumah orang tua bayi.'),
  (3103, 3, 'budaya', 3, NULL, 'Pemerintah kota mengusung misi “Kota Beras Serambi Madinah”, yakni menghadirkan syiar Islam dalam kegiatan masyarakat. Peninggalan sejarah lokal antara lain Batu Lasuang Inyiak Gulambai di Kelurahan KTK, dan transportasi tradisional bendi masih dikenal.');

-- ---------- konten: wisata (6 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (3201, 3, 'wisata', 1, 'Hamparan sawah Bareh Solok', 'sekitar 21% lahan kota berupa sawah.'),
  (3202, 3, 'wisata', 2, NULL, 'Masjid Agung Al-Muhsinin dan Taman Syech Kukut.'),
  (3203, 3, 'wisata', 3, 'Pasar Raya Solok', 'pusat perdagangan hasil bumi.'),
  (3204, 3, 'wisata', 4, 'Batu Lasuang Inyiak Gulambai', 'situs sejarah di Kelurahan KTK.'),
  (3205, 3, 'wisata', 5, NULL, 'Gerbang menuju Danau Singkarak di Kabupaten Solok (kota berbatasan dengan Kecamatan X Koto Singkarak).'),
  (3206, 3, 'wisata', 6, 'Mudah dijangkau', '±75 menit ke Padang, 60 menit ke Padang Panjang, dan 40 menit ke Sawahlunto.');

-- ---------- konten: makanan (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (3301, 3, 'makanan', 1, 'Nasi dari Bareh Solok', 'beras berkualitas unggul yang menjadi kebanggaan kota.'),
  (3302, 3, 'makanan', 2, 'Pepes Bilih Singkarak', 'pepes ikan bilih dari Danau Singkarak.'),
  (3303, 3, 'makanan', 3, NULL, 'Gulai Ayam Hitam dan Pangek Sasau.'),
  (3304, 3, 'makanan', 4, 'Ampiang Dadiah', 'emping ketan disajikan dengan dadih (yogurt tradisional Minang).');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (3401, 3, 'fakta', 1, NULL, 'Tiga sungai melintasi kota: Batang Lembang, Batang Gawan, dan Batang Air Binguang.'),
  (3402, 3, 'fakta', 2, NULL, 'Kota Solok termasuk salah satu dari empat kota dalam wilayah properti Warisan Dunia UNESCO Ombilin.'),
  (3403, 3, 'fakta', 3, NULL, 'Hanya sekitar 0,14% dari luas Provinsi Sumatera Barat, tetapi dijuluki kota penghasil beras terbaik.'),
  (3404, 3, 'fakta', 4, NULL, 'Curah hujan rata-rata tahunan sekitar 2.546 mm (Climate-Data).');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (301, 3, 'UU No. 58/2024'),
  (302, 3, 'detikSumut'),
  (303, 3, 'Wikipedia (data BPS)'),
  (304, 3, 'UNESCO WHC'),
  (305, 3, 'jurnal UNP & UIN Imam Bonjol');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (301, 3, 1, 1, 'Kota Solok dijuluki ….', 'D', 'Solok dikenal sebagai penghasil Bareh Solok (Beras Solok) berkualitas unggul.'),
  (302, 3, 2, 2, 'Ketinggian Kota Solok dari permukaan laut sekitar ….', 'C', 'Topografi Solok berupa dataran dan perbukitan setinggi sekitar 390 mdpl; 930 m adalah ketinggian Bukittinggi.'),
  (303, 3, 3, 1, 'Singkatan BERAS pada motto Kota Solok berarti ….', 'D', 'BERAS = Bersih, Elok, Rapi, Aman, dan Sejahtera.'),
  (304, 3, 4, 3, 'Kota Solok diresmikan sebagai kotamadya pada tanggal ….', 'D', 'Peresmian pada 16 Desember 1970; 17 Desember 1970 adalah patokan hari jadi Payakumbuh.'),
  (305, 3, 5, 2, 'Ampiang dadiah terbuat dari ….', 'C', 'Ampiang dadiah memadukan emping ketan dengan dadih.'),
  (306, 3, 6, 4, 'Panitia persiapan peresmian Nagari Solok menjadi kotamadya yang dibentuk 6 Januari 1968 dinamakan ….', 'A', 'Panitia Sepuluh dibentuk pada 6 Januari 1968.'),
  (307, 3, 7, 1, 'Ikan bilih dari Danau Singkarak diolah menjadi kuliner khas Solok berupa ….', 'A', 'Pepes bilih Singkarak termasuk kuliner khas Solok.'),
  (308, 3, 8, 3, 'Dua kecamatan di Kota Solok adalah ….', 'A', 'Kota Solok terdiri atas Kecamatan Lubuk Sikarah dan Tanjung Harapan.'),
  (309, 3, 9, 2, 'Tradisi “turun mandi bayi” di Solok dilakukan dengan ….', 'B', 'Bayi dibawa ke sungai, lalu keluarga makan bersama di rumah orang tua bayi.'),
  (310, 3, 10, 4, 'Kota Solok diresmikan sebagai kotamadya oleh Menteri Dalam Negeri ….', 'B', 'Peresmian 16 Desember 1970 dilakukan Mendagri Amir Mahmud.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (3011, 301, 'A', 'Kota Tabuik'),
  (3012, 301, 'B', 'Kota Hujan'),
  (3013, 301, 'C', 'Kota Tambang'),
  (3014, 301, 'D', 'Kota Beras'),
  (3021, 302, 'A', '93 meter'),
  (3022, 302, 'B', '930 meter'),
  (3023, 302, 'C', '390 meter'),
  (3024, 302, 'D', '1.390 meter'),
  (3031, 303, 'A', 'Bersih, Elok, Ramah, Aman, dan Sehat'),
  (3032, 303, 'B', 'Bersatu, Energik, Rajin, Aktif, dan Sukses'),
  (3033, 303, 'C', 'Bersih, Enak, Rapi, Asri, dan Sejuk'),
  (3034, 303, 'D', 'Bersih, Elok, Rapi, Aman, dan Sejahtera'),
  (3041, 304, 'A', '6 Januari 1968'),
  (3042, 304, 'B', '23 Maret 1956'),
  (3043, 304, 'C', '17 Desember 1970'),
  (3044, 304, 'D', '16 Desember 1970'),
  (3051, 305, 'A', 'tepung beras dan santan'),
  (3052, 305, 'B', 'ubi kayu dan gula aren'),
  (3053, 305, 'C', 'emping beras ketan dan dadih (yogurt tradisional Minang)'),
  (3054, 305, 'D', 'ikan bilih dan cabai'),
  (3061, 306, 'A', 'Panitia Sepuluh'),
  (3062, 306, 'B', 'Panitia Lima'),
  (3063, 306, 'C', 'Panitia Tujuh'),
  (3064, 306, 'D', 'Panitia Sembilan'),
  (3071, 307, 'A', 'pepes bilih'),
  (3072, 307, 'B', 'rendang bilih'),
  (3073, 307, 'C', 'sate bilih'),
  (3074, 307, 'D', 'bakso bilih'),
  (3081, 308, 'A', 'Lubuk Sikarah dan Tanjung Harapan'),
  (3082, 308, 'B', 'Kubung dan Gunung Talang'),
  (3083, 308, 'C', 'Lembah Segar dan Silungkang'),
  (3084, 308, 'D', 'Guguk Panjang dan Aur Birugo'),
  (3091, 309, 'A', 'mengarak bayi keliling nagari dengan bendi'),
  (3092, 309, 'B', 'membawa bayi ke sungai terdekat lalu makan bersama'),
  (3093, 309, 'C', 'menenun kain khusus untuk bayi'),
  (3094, 309, 'D', 'melepas burung merpati di tepi sawah'),
  (3101, 310, 'A', 'Rudini'),
  (3102, 310, 'B', 'Amir Mahmud'),
  (3103, 310, 'C', 'Soepardjo Rustam'),
  (3104, 310, 'D', 'Hari Sabarno');
