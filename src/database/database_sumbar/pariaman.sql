-- =====================================================================
-- pariaman.sql  |  Kota Pariaman  (kota_id = 4)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 4;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (4, 'pariaman', 'Kota Pariaman', 'Kota Tabuik di pesisir barat');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (401, 4, 1, 'Julukan', 'Kota Tabuik • kota pantai dan bahari'),
  (402, 4, 2, 'Motto', 'Sabiduak Sadayuang (satu perahu, sama-sama mendayung)'),
  (403, 4, 3, 'Pembentukan', 'Kota otonom sejak 10 April 2002 (UU No. 12/2002), dimekarkan dari Kabupaten Padang Pariaman'),
  (404, 4, 4, 'Wilayah', '4 kecamatan, 71 desa/kelurahan, 73,36 km², garis pantai ±12 km, ±97 ribu jiwa (BPS 2023)');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (401, 4, 'Kota Tabuik'),
  (402, 4, 'kota pantai dan bahari');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (4001, 4, 'sejarah', 1, NULL, 'Pada abad ke-16, Pariaman telah menjadi pelabuhan penting bagi permukiman Minangkabau di pedalaman. Pedagang dari India bagian barat dan kemudian Eropa datang untuk membeli lada, emas, dan hasil bumi pedalaman. Nama “Pariaman” disebut berarti “daerah aman”.'),
  (4002, 4, 'sejarah', 2, NULL, 'Awal abad ke-17 pelabuhan ini dikuasai Kesultanan Aceh. Belanda resmi menguasainya pada 1663 lewat perjanjian dengan Aceh, membangun loji pada 1671 dan benteng sekitar 1684, lalu meninggalkannya pada 1770. Pada awal abad ke-20 perannya meredup karena Padang menjadi pusat kegiatan Belanda.'),
  (4003, 4, 'sejarah', 3, NULL, 'Pariaman semula bagian Kabupaten Padang Pariaman dan menjadi kota otonom pada 10 April 2002 berdasarkan UU No. 12 Tahun 2002.');

-- ---------- konten: budaya (2 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (4101, 4, 'budaya', 1, NULL, 'Ikon budaya Pariaman adalah Tabuik (Hoyak Tabuik), perayaan tahunan pada 10 Muharram untuk mengenang wafatnya cucu Nabi Muhammad, Hasan dan Husein. Kata “tabuik” berasal dari bahasa Arab tabut (peti). Tradisi ini dibawa pada 1818 oleh bekas tentara Inggris asal India yang menetap di Pariaman.'),
  (4102, 4, 'budaya', 2, NULL, 'Dua Tabuik, Tabuik Pasa dan Tabuik Subarang, diarak dan “dihoyak” (diguncang) diiringi tambur dan tasa, lalu dibuang ke laut di Pantai Gandoriah menjelang matahari terbenam. Pada 2026 Kementerian Kebudayaan meminta Pemko Pariaman dan Pemprov Sumbar menyiapkan usulan Tabuik sebagai Warisan Budaya Takbenda UNESCO.');

-- ---------- konten: wisata (5 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (4201, 4, 'wisata', 1, 'Pantai Gandoriah', 'pantai utama di pusat kota, dengan stasiun kereta api tepat di depan gerbangnya.'),
  (4202, 4, 'wisata', 2, NULL, 'Pulau Angso Duo, Pulau Kasiak, Pulau Tangah, dan Pulau Ujuang.'),
  (4203, 4, 'wisata', 3, NULL, 'Pantai Kata, Pantai Cermin, dan Pantai Pauh.'),
  (4204, 4, 'wisata', 4, NULL, 'Rumah Gadang Moh. Sholeh dan penangkaran penyu.'),
  (4205, 4, 'wisata', 5, NULL, 'Peninggalan sejarah seperti meriam kuno, kuburan panjang, dan guci badano.');

-- ---------- konten: makanan (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (4301, 4, 'makanan', 1, 'Nasi Sek', 'nasi bungkus khas Pariaman.'),
  (4302, 4, 'makanan', 2, 'Sala Lauak', 'gorengan ikan khas pantai.'),
  (4303, 4, 'makanan', 3, NULL, 'Rakik Udang dan aneka olahan hasil laut.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (4401, 4, 'fakta', 1, NULL, 'Pariaman adalah semi-enclave di Kabupaten Padang Pariaman dan berbatasan dengan Selat Mentawai di barat.'),
  (4402, 4, 'fakta', 2, NULL, 'Sekitar 79% lahan kota dipakai untuk pertanian, dan Bandara Internasional Minangkabau berada dekat kota.'),
  (4403, 4, 'fakta', 3, NULL, 'Pariaman, Padang, dan Padang Pariaman ditetapkan sebagai kawasan metropolitan Palapa (Padang–Lubuk Alung–Pariaman) dalam RPJMN 2015–2019.'),
  (4404, 4, 'fakta', 4, NULL, 'Puncak Tabuik menarik ribuan pengunjung ke Pantai Gandoriah setiap tahun.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (401, 4, 'Wikipedia (data BPS)'),
  (402, 4, 'ANTARA'),
  (403, 4, 'CNN Indonesia'),
  (404, 4, 'NU Online'),
  (405, 4, 'repositori UNP & UNRI'),
  (406, 4, 'UIR');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (401, 4, 1, 1, 'Tradisi budaya paling terkenal dari Kota Pariaman adalah ….', 'B', 'Tabuik (Hoyak Tabuik) adalah ikon budaya dan wisata Pariaman.'),
  (402, 4, 2, 2, 'Puncak perayaan Tabuik jatuh pada tanggal … Muharram.', 'C', 'Tabuik digelar setiap 10 Muharram (Hari Asyura).'),
  (403, 4, 3, 1, 'Pantai utama di pusat Kota Pariaman adalah ….', 'B', 'Pantai Gandoriah adalah destinasi utama dan lokasi pembuangan Tabuik.'),
  (404, 4, 4, 3, 'Motto Kota Pariaman “Sabiduak Sadayuang” bermakna ….', 'A', 'Sabiduak Sadayuang secara harfiah berarti satu perahu, bersama-sama mendayungnya.'),
  (405, 4, 5, 2, 'Dua Tabuik yang diarak dalam perayaan Tabuik bernama ….', 'C', 'Tabuik Pasa berasal dari wilayah selatan sungai; Tabuik Subarang dari seberangnya.'),
  (406, 4, 6, 4, 'Tradisi Tabuik dibawa ke Pariaman pada 1818 oleh ….', 'D', 'Tabuik dibawa oleh bekas tentara Inggris dari India yang menetap setelah Inggris menyerahkan wilayah ini kembali kepada Belanda.'),
  (407, 4, 7, 1, 'Kuliner khas Pantai Gandoriah yang disebut bersama nasi sek adalah ….', 'C', 'Nasi sek, sala lauak, dan rakik udang adalah kuliner khas kawasan pantai ini.'),
  (408, 4, 8, 3, 'Pariaman menjadi kota otonom terpisah dari Kabupaten Padang Pariaman pada tahun ….', 'A', 'Pariaman menjadi kota otonom pada 10 April 2002 berdasarkan UU No. 12/2002.'),
  (409, 4, 9, 2, 'Panjang garis pantai Kota Pariaman sekitar ….', 'B', 'Pariaman memiliki garis pantai ±12 km.'),
  (410, 4, 10, 4, 'Pelabuhan Pariaman secara resmi berada di bawah kendali Belanda pada 1663 melalui perjanjian dengan ….', 'D', 'Pada awal abad ke-17 Pariaman dikuasai Aceh; Belanda mengambil alih lewat perjanjian dengan Aceh pada 1663.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (4011, 401, 'A', 'Pacu Jawi'),
  (4012, 401, 'B', 'Tabuik'),
  (4013, 401, 'C', 'Tari Piring'),
  (4014, 401, 'D', 'Randai'),
  (4021, 402, 'A', '1'),
  (4022, 402, 'B', '12'),
  (4023, 402, 'C', '10'),
  (4024, 402, 'D', '27'),
  (4031, 403, 'A', 'Pantai Air Manis'),
  (4032, 403, 'B', 'Pantai Gandoriah'),
  (4033, 403, 'C', 'Pantai Padang'),
  (4034, 403, 'D', 'Pantai Carocok'),
  (4041, 404, 'A', 'satu perahu, sama-sama mendayung'),
  (4042, 404, 'B', 'bersih, indah, dan aman'),
  (4043, 404, 'C', 'laut sumber kehidupan'),
  (4044, 404, 'D', 'bersatu dalam adat dan agama'),
  (4051, 405, 'A', 'Tabuik Atas dan Tabuik Bawah'),
  (4052, 405, 'B', 'Tabuik Gadang dan Tabuik Ketek'),
  (4053, 405, 'C', 'Tabuik Pasa dan Tabuik Subarang'),
  (4054, 405, 'D', 'Tabuik Darek dan Tabuik Pasisia'),
  (4061, 406, 'A', 'pedagang Tionghoa dari Padang'),
  (4062, 406, 'B', 'ulama dari Mesir'),
  (4063, 406, 'C', 'serdadu VOC asal Ambon'),
  (4064, 406, 'D', 'bekas tentara Inggris asal India yang menetap di Pariaman'),
  (4071, 407, 'A', 'batiah'),
  (4072, 407, 'B', 'galamai'),
  (4073, 407, 'C', 'sala lauak'),
  (4074, 407, 'D', 'karupuak sanjai'),
  (4081, 408, 'A', '2002'),
  (4082, 408, 'B', '1956'),
  (4083, 408, 'C', '1970'),
  (4084, 408, 'D', '1998'),
  (4091, 409, 'A', '2 km'),
  (4092, 409, 'B', '12 km'),
  (4093, 409, 'C', '30 km'),
  (4094, 409, 'D', '75 km'),
  (4101, 410, 'A', 'Kerajaan Pagaruyung'),
  (4102, 410, 'B', 'Kesultanan Banten'),
  (4103, 410, 'C', 'Kesultanan Johor'),
  (4104, 410, 'D', 'Kesultanan Aceh');
