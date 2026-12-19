-- =====================================================================
-- sawahlunto.sql  |  Kota Sawahlunto  (kota_id = 6)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 6;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (6, 'sawahlunto', 'Kota Sawahlunto', 'Kota tambang batu bara berstatus Warisan Dunia UNESCO');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (601, 6, 1, 'Julukan', 'Kota Tambang • Kota Wisata Tambang'),
  (602, 6, 2, 'Status istimewa', 'Warisan Dunia UNESCO: Ombilin Coal Mining Heritage of Sawahlunto (2019)'),
  (603, 6, 3, 'Pembentukan', '23 Maret 1956 (UU No. 8/1956; ditegaskan UU No. 57/2024)'),
  (604, 6, 4, 'Wilayah', '4 kecamatan: Lembah Segar, Barangin, Silungkang, Talawi; juga memiliki Taman Bumi (Geopark) Sawahlunto');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (601, 6, 'Kota Tambang'),
  (602, 6, 'Kota Wisata Tambang');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (6001, 6, 'sejarah', 1, NULL, 'Batu bara Ombilin ditemukan insinyur W.H. de Greve pada 1868. Tambang Ombilin resmi berdiri pada 1891 dan mulai berproduksi pada 1892 di kawasan Sungai Durian. Dari sini lahir sebuah kota tambang terencana yang pada masa kejayaannya dihuni sekitar 7.000 jiwa.'),
  (6002, 6, 'sejarah', 2, NULL, 'Pekerjanya terdiri dari warga Minangkabau, pekerja kontrak dari Jawa dan Tiongkok, serta narapidana yang dipekerjakan paksa dan dikenal sebagai “orang rantai”. Batu bara diangkut lewat jalur kereta api bergerigi sepanjang 155 km ke pelabuhan Emmahaven di pesisir (kini Teluk Bayur, Padang). Produksi puncak terjadi pada 1939 (sekitar 600.000 ton per tahun).'),
  (6003, 6, 'sejarah', 3, NULL, 'Setelah tambang menurun, Sawahlunto beralih ke pariwisata warisan. Pada 6 Juli 2019, dalam sidang ke-43 Komite Warisan Dunia di Baku, Azerbaijan, UNESCO menetapkan Ombilin Coal Mining Heritage of Sawahlunto sebagai Warisan Dunia dengan kriteria (ii) dan (iv). Properti ini terdiri dari 12 komponen di tiga area (A: tambang dan kota tambang, B: jalur kereta api, C: pelabuhan) dengan luas inti 268,18 hektare.');

-- ---------- konten: budaya (2 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (6101, 6, 'budaya', 1, NULL, 'Sawahlunto adalah kota multietnis hasil sejarah pertambangan. Tradisi Makan Bajamba (makan bersama berhadapan) tetap dipertahankan sebagai ajang bermusyawarah, dan pemerintah melestarikan penganan Lamang Tungkek yang telah ditetapkan sebagai Warisan Budaya Takbenda Indonesia.'),
  (6102, 6, 'budaya', 2, NULL, 'Di Nagari Silungkang, tenun Songket Silungkang diwariskan turun-temurun dengan motif seperti Kaluak Paku, Pucuak Rabuang, Itiak Pulang Patang, dan Buruang Merak. Setiap tahun digelar Sawahlunto International Songket Silungkang Carnival (SISCa), misalnya pada 4–6 September 2026.');

-- ---------- konten: wisata (5 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (6201, 6, 'wisata', 1, 'Museum Situs Lubang Tambang Mbah Soero', 'terowongan tambang pertama di Lembah Segar yang dibuka pada 1898 dan kini dapat dimasuki dengan pemandu dan helm.'),
  (6202, 6, 'wisata', 2, 'Museum Goedang Ransoem', 'bekas dapur umum pekerja tambang yang dibangun pada 1918.'),
  (6203, 6, 'wisata', 3, 'Museum Kereta Api Sawahlunto (1902)', 'disebut museum kereta api tertua kedua di Indonesia.'),
  (6204, 6, 'wisata', 4, NULL, 'Kereta wisata Mak Itam, Danau Biru, Taman Wisata Kandi (Danau Kandi), Puncak Cemara, dan Pemakaman Belanda (±90 makam).'),
  (6205, 6, 'wisata', 5, NULL, 'Desa Wisata Rantih dengan Air Terjun Sungai Bikan setinggi ±30 m, serta Silungkang Art Centre untuk songket.');

-- ---------- konten: makanan (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (6301, 6, 'makanan', 1, 'Lamang Tungkek', 'penganan tepung beras bersantan yang disajikan pada Idul Adha; Warisan Budaya Takbenda Indonesia.'),
  (6302, 6, 'makanan', 2, NULL, 'Hidangan bersama dalam tradisi Makan Bajamba pada acara-acara besar kota.'),
  (6303, 6, 'makanan', 3, NULL, 'Aneka masakan Minang yang mudah ditemukan di pusat kota.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (6401, 6, 'fakta', 1, NULL, 'Dahulu Goedang Ransoem mampu memasak untuk lebih dari 6.000 orang setiap hari, termasuk para tahanan.'),
  (6402, 6, 'fakta', 2, NULL, 'Nama “Mbah Soero” berasal dari cerita rakyat tentang mandor yang bijaksana dan dihormati.'),
  (6403, 6, 'fakta', 3, NULL, 'Properti UNESCO Ombilin membentang di tiga kabupaten dan empat kota, termasuk Sawahlunto, Solok, Padang Panjang, dan Padang.'),
  (6404, 6, 'fakta', 4, NULL, 'Pada 2024 pemerintah memberlakukan UU No. 57/2024 yang menyebut wisata Tambang Batu Bara Ombilin dan Taman Bumi Sawahlunto sebagai karakteristik kota ini.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (601, 6, 'UNESCO WHC (Decision 43 COM 8B.17'),
  (602, 6, 'dokumen ICOMOS)'),
  (603, 6, 'Kemenparekraf'),
  (604, 6, 'UU No. 57/2024'),
  (605, 6, 'Koran Jakarta'),
  (606, 6, 'Media Indonesia'),
  (607, 6, 'RRI');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (601, 6, 1, 1, 'Sawahlunto dikenal luas sebagai kota ….', 'B', 'Sawahlunto lahir dari pertambangan batu bara Ombilin.'),
  (602, 6, 2, 2, 'Tambang batu bara Ombilin ditetapkan sebagai Warisan Dunia UNESCO pada tahun ….', 'C', 'Penetapan dilakukan pada 6 Juli 2019.'),
  (603, 6, 3, 1, 'Kain tenun khas Silungkang, Sawahlunto, adalah ….', 'A', 'Songket Silungkang ditenun turun-temurun di Nagari Silungkang.'),
  (604, 6, 4, 3, 'Panjang jalur kereta api bergerigi yang menghubungkan tambang dengan pelabuhan dalam properti Warisan Dunia Ombilin adalah ….', 'A', 'Area B adalah jalur kereta api pegunungan bergerigi sepanjang 155 km menuju Emmahaven.'),
  (605, 6, 5, 2, 'Batu bara Ombilin ditemukan pada 1868 oleh insinyur Belanda ….', 'D', 'Ir. W.H. de Greve menemukan batu bara Ombilin pada 1868.'),
  (606, 6, 6, 4, 'Sidang Komite Warisan Dunia UNESCO yang menetapkan Ombilin berlangsung di ….', 'A', 'Penetapan terjadi pada sidang ke-43 di Baku, Azerbaijan, 2019.'),
  (607, 6, 7, 1, 'Tambang batu bara Ombilin di Sawahlunto ditetapkan UNESCO sebagai ….', 'C', 'Ombilin Coal Mining Heritage of Sawahlunto masuk Daftar Warisan Dunia.'),
  (608, 6, 8, 3, 'Pada masa operasinya, Goedang Ransoem mampu memasak untuk lebih dari … orang per hari.', 'C', 'Dapur ini mampu melayani lebih dari 6.000 orang per hari, termasuk para tahanan.'),
  (609, 6, 9, 2, 'Museum Goedang Ransoem dahulu berfungsi sebagai ….', 'A', 'Gedung dibangun 1918 sebagai dapur umum pekerja tambang.'),
  (610, 6, 10, 4, 'Ombilin dicatat sebagai Warisan Dunia berdasarkan kriteria budaya nomor ….', 'D', 'Keputusan 43 COM 8B.17 menyebut kriteria (ii) pertukaran teknologi pertambangan dan (iv) contoh ansambel teknologi.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (6011, 601, 'A', 'pelabuhan laut'),
  (6012, 601, 'B', 'tambang batu bara'),
  (6013, 601, 'C', 'penghasil beras'),
  (6014, 601, 'D', 'pusat pendidikan Islam'),
  (6021, 602, 'A', '2009'),
  (6022, 602, 'B', '2015'),
  (6023, 602, 'C', '2019'),
  (6024, 602, 'D', '2023'),
  (6031, 603, 'A', 'Songket Silungkang'),
  (6032, 603, 'B', 'Batik Pekalongan'),
  (6033, 603, 'C', 'Ulos Batak'),
  (6034, 603, 'D', 'Tenun Ikat Sumba'),
  (6041, 604, 'A', '155 km'),
  (6042, 604, 'B', '55 km'),
  (6043, 604, 'C', '255 km'),
  (6044, 604, 'D', '355 km'),
  (6051, 605, 'A', 'H.M. de Kock'),
  (6052, 605, 'B', 'Kapten Bauer'),
  (6053, 605, 'C', 'Rook Maker'),
  (6054, 605, 'D', 'W.H. de Greve'),
  (6061, 606, 'A', 'Baku, Azerbaijan'),
  (6062, 606, 'B', 'Manama, Bahrain'),
  (6063, 606, 'C', 'Fuzhou, Tiongkok'),
  (6064, 606, 'D', 'Paris, Prancis'),
  (6071, 607, 'A', 'Geopark Global'),
  (6072, 607, 'B', 'Memori Dunia'),
  (6073, 607, 'C', 'Warisan Dunia'),
  (6074, 607, 'D', 'Cagar Biosfer'),
  (6081, 608, 'A', '600'),
  (6082, 608, 'B', '2.500'),
  (6083, 608, 'C', '6.000'),
  (6084, 608, 'D', '16.000'),
  (6091, 609, 'A', 'dapur umum bagi pekerja tambang'),
  (6092, 609, 'B', 'gudang senjata'),
  (6093, 609, 'C', 'stasiun kereta api'),
  (6094, 609, 'D', 'rumah sakit pekerja'),
  (6101, 610, 'A', '(i) dan (iii)'),
  (6102, 610, 'B', '(iii) dan (vi)'),
  (6103, 610, 'C', '(i) dan (vi)'),
  (6104, 610, 'D', '(ii) dan (iv)');
