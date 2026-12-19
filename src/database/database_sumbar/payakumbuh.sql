-- =====================================================================
-- payakumbuh.sql  |  Kota Payakumbuh  (kota_id = 5)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 5;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (5, 'payakumbuh', 'Kota Payakumbuh', 'Kota Randang di kaki Gunung Sago');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (501, 5, 1, 'Julukan', 'Kota Randang (Payakumbuh City of Randang) • dahulu Kota Batiah dan Kota Galamai'),
  (502, 5, 2, 'Pembentukan', '23 Maret 1956 (UU No. 8/1956; ditegaskan UU No. 56/2024) • hari jadi 17 Desember'),
  (503, 5, 3, 'Wilayah', '5 kecamatan, 80,43 km², ±148 ribu jiwa (estimasi BPS 2025)'),
  (504, 5, 4, 'Letak', 'Dataran tinggi Minangkabau, 120 km dari Padang, dikelilingi Kabupaten Lima Puluh Kota');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (501, 5, 'Kota Randang (Payakumbuh City of Randang)'),
  (502, 5, 'dahulu Kota Batiah dan Kota Galamai');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (5001, 5, 'sejarah', 1, NULL, 'Payakumbuh dalam bahasa Minang berarti “rawa berumput”, menandakan wilayah ini semula berawa. Pada masa kolonial, kota ini menjadi ibu kota Afdeeling Limapuluh Kota dan menyerap konsep tata kota Belanda.'),
  (5002, 5, 'sejarah', 2, NULL, 'Setelah kemerdekaan, Payakumbuh dibentuk sebagai Kota Kecil melalui UU No. 8 Tahun 1956 (tanggal pembentukan 23 Maret 1956). Penetapan hari jadi pada 17 Desember mengacu pada pelaksanaan pemerintahan Kotamadya Payakumbuh tahun 1970 (Permendagri No. 8/1970).'),
  (5003, 5, 'sejarah', 3, NULL, 'UU No. 56 Tahun 2024 kemudian menggantikan ketentuan UU 1956 itu dan menegaskan kedudukan Payakumbuh sebagai kota di Provinsi Sumatera Barat. Kota ini enclave: dikelilingi Kabupaten Lima Puluh Kota tetapi berdiri sendiri secara administratif.');

-- ---------- konten: budaya (2 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (5101, 5, 'budaya', 1, NULL, 'Payakumbuh adalah kota kuliner. Sekitar 2018–2019 pemerintah kota mengubah ikon dari Kota Batiah menjadi Kota Randang, lengkap dengan Kampung Randang, Sentra IKM Randang, program School of Randang, dan tagline “Ingat Randang, Ingat Payakumbuh”.'),
  (5102, 5, 'budaya', 2, NULL, 'Kota ini dikenal juga dengan pacu itiak (balap itik) dan rumah gadang tua seperti Rumah Gadang Sungai Baringin. Payakumbuh dan nagari-nagari sekitarnya disebut sebagai asal orang Negeri Sembilan di Malaysia.');

-- ---------- konten: wisata (6 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (5201, 5, 'wisata', 1, 'Kampung Randang di kawasan Lampasi, Kecamatan Lamposi Tigo Nagari', 'pusat usaha rendang dan wisata gastronomi.'),
  (5202, 5, 'wisata', 2, 'Ngalau Indah', 'gua dengan stalaktit dan stalagmit serta pemandangan kota.'),
  (5203, 5, 'wisata', 3, 'Masjid Tuo Koto Nan Ampek', 'salah satu masjid tertua di Sumatera Barat berarsitektur Minangkabau.'),
  (5204, 5, 'wisata', 4, NULL, 'Rumah Gadang Sungai Baringin di antara sawah.'),
  (5205, 5, 'wisata', 5, NULL, 'Pemandangan Gunung Sago dari kota.'),
  (5206, 5, 'wisata', 6, 'Dekat kota (Kabupaten Lima Puluh Kota)', 'Lembah Harau, lembah karst dengan tebing curam dan air terjun.');

-- ---------- konten: makanan (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (5301, 5, 'makanan', 1, 'Randang (rendang)', 'daging dimasak santan dan rempah hingga kuahnya mengering; di Payakumbuh dibuat dari beragam bahan.'),
  (5302, 5, 'makanan', 2, 'Batiah', 'camilan sejenis rengginang dari beras ketan.'),
  (5303, 5, 'makanan', 3, 'Galamai', 'camilan sejenis dodol dari tepung beras ketan.'),
  (5304, 5, 'makanan', 4, NULL, 'Karupuak Sanjai, Karupuak Lado, dan Bareh Randang.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (5401, 5, 'fakta', 1, NULL, 'Payakumbuh meraih penghargaan Adipura kategori kota kecil untuk ketujuh kalinya pada 2013.'),
  (5402, 5, 'fakta', 2, NULL, 'Pada 2013 Provinsi Sumatera Barat mengakui Payakumbuh sebagai kota penghasil randang.'),
  (5403, 5, 'fakta', 3, NULL, 'Rendang adalah masakan Minangkabau yang pada jajak pendapat CNN Go 2011 menduduki peringkat pertama makanan terlezat dunia.'),
  (5404, 5, 'fakta', 4, NULL, 'Payakumbuh pernah dikenal dengan julukan Kota Batiah dan Kota Galamai sebelum Kota Randang.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (501, 5, 'UU No. 56/2024 & draf RUU (DPR)'),
  (502, 5, 'Wikipedia (data BPS)'),
  (503, 5, 'BRIN Purbawidya'),
  (504, 5, 'jurnal Poltekstahid & UNRI'),
  (505, 5, 'Merah Putih'),
  (506, 5, 'iNews');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (501, 5, 1, 1, 'Payakumbuh kini mempromosikan diri sebagai ….', 'A', 'Payakumbuh mengubah ikon menjadi Kota Randang.'),
  (502, 5, 2, 2, 'Camilan sejenis dodol dari tepung beras ketan yang pernah menjadi julukan Payakumbuh adalah ….', 'D', 'Payakumbuh pernah dijuluki Kota Galamai dan Kota Batiah.'),
  (503, 5, 3, 1, 'Sebelum menjadi Kota Randang, Payakumbuh lebih dulu dikenal sebagai Kota ….', 'B', 'Ikon lama Payakumbuh adalah Kota Batiah.'),
  (504, 5, 4, 3, 'Hari jadi Kota Payakumbuh diperingati setiap tanggal ….', 'C', 'Hari jadi mengacu pada 17 Desember 1970 (Permendagri No. 8/1970).'),
  (505, 5, 5, 2, 'Gunung yang tampak di depan Kota Payakumbuh adalah ….', 'A', 'Payakumbuh berada di depan Gunung Sago.'),
  (506, 5, 6, 4, 'Tagline Pemerintah Kota Payakumbuh yang kembali dideklarasikan pada HUT kota 17 Desember 2019 adalah ….', 'D', 'Tagline resmi pada HUT kota 2019 adalah “Ingat Randang, Ingat Payakumbuh”.'),
  (507, 5, 7, 1, 'Rendang berasal dari masakan suku ….', 'B', 'Rendang adalah masakan khas Minangkabau, Sumatera Barat.'),
  (508, 5, 8, 3, 'Secara administratif Payakumbuh adalah enclave yang dikelilingi Kabupaten ….', 'B', 'Payakumbuh dikelilingi Kabupaten Lima Puluh Kota tetapi berdiri sendiri secara administratif.'),
  (509, 5, 9, 2, 'Kampung Randang di Payakumbuh terletak di kawasan ….', 'C', 'Kampung Randang berada di Jalan Tan Malaka, Lampasi, Kecamatan Lamposi Tigo Nagari.'),
  (510, 5, 10, 4, 'Payakumbuh menerima Adipura kategori kota kecil untuk ketujuh kalinya pada tahun ….', 'B', 'Pada 2013 Payakumbuh menerima Adipura untuk ketujuh kalinya.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (5011, 501, 'A', 'Kota Randang (City of Randang)'),
  (5012, 501, 'B', 'Kota Beras'),
  (5013, 501, 'C', 'Kota Tabuik'),
  (5014, 501, 'D', 'Kota Hujan'),
  (5021, 502, 'A', 'batiah'),
  (5022, 502, 'B', 'sanjai'),
  (5023, 502, 'C', 'lamang'),
  (5024, 502, 'D', 'galamai'),
  (5031, 503, 'A', 'Tambang'),
  (5032, 503, 'B', 'Batiah'),
  (5033, 503, 'C', 'Gelombang'),
  (5034, 503, 'D', 'Bendi'),
  (5041, 504, 'A', '7 Agustus'),
  (5042, 504, 'B', '22 Desember'),
  (5043, 504, 'C', '17 Desember'),
  (5044, 504, 'D', '1 Desember'),
  (5051, 505, 'A', 'Gunung Sago'),
  (5052, 505, 'B', 'Gunung Kerinci'),
  (5053, 505, 'C', 'Gunung Talamau'),
  (5054, 505, 'D', 'Gunung Tandikat'),
  (5061, 506, 'A', '“Payakumbuh, Rumah Rendang Dunia”'),
  (5062, 506, 'B', '“Rendang Payakumbuh, Cita Rasa Nusantara”'),
  (5063, 506, 'C', '“Datang ke Payakumbuh, Makan Randang”'),
  (5064, 506, 'D', '“Ingat Randang, Ingat Payakumbuh”'),
  (5071, 507, 'A', 'Batak'),
  (5072, 507, 'B', 'Minangkabau'),
  (5073, 507, 'C', 'Jawa'),
  (5074, 507, 'D', 'Bugis'),
  (5081, 508, 'A', 'Agam'),
  (5082, 508, 'B', 'Lima Puluh Kota'),
  (5083, 508, 'C', 'Tanah Datar'),
  (5084, 508, 'D', 'Padang Pariaman'),
  (5091, 509, 'A', 'Ngarai Sianok'),
  (5092, 509, 'B', 'Gandoriah'),
  (5093, 509, 'C', 'Lampasi (Lamposi Tigo Nagari)'),
  (5094, 509, 'D', 'Silungkang'),
  (5101, 510, 'A', '2008'),
  (5102, 510, 'B', '2013'),
  (5103, 510, 'C', '2010'),
  (5104, 510, 'D', '2016');
