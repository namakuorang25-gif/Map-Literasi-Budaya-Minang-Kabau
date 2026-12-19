-- =====================================================================
-- padang.sql  |  Kota Padang  (kota_id = 7)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 7;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (7, 'padang', 'Kota Padang', 'Ibu kota Sumatera Barat dan gerbang kuliner Minang');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (701, 7, 1, 'Julukan / Motto', 'Padang Kota Tercinta'),
  (702, 7, 2, 'Hari jadi', '7 Agustus 1669 (ditetapkan melalui SK Walikotamadya Padang tahun 1986)'),
  (703, 7, 3, 'Pembentukan', '23 Maret 1956 (UU No. 9/1956 Kota-Besar; ditegaskan UU No. 55/2024)'),
  (704, 7, 4, 'Wilayah', 'Ibu kota Provinsi Sumatera Barat, 11 kecamatan, ±695 km²');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (701, 7, 'Padang Kota Tercinta');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (7001, 7, 'sejarah', 1, NULL, 'Padang tumbuh sebagai pelabuhan dan pos dagang di bawah VOC. Hari jadi kota ditetapkan pada 7 Agustus 1669, yaitu malam ketika masyarakat Pauh dan Koto Tangah menyerang dan membakar loji Belanda di Muaro Batang Arau sebagai perlawanan terhadap monopoli dagang VOC.'),
  (7002, 7, 'sejarah', 2, NULL, 'Pada masa kolonial, Padang berkembang sebagai kota pelabuhan; kawasan Kota Tua di tepi Batang Arau dan Gedung Balai Kota Lama (1936) menjadi saksinya. Pelabuhan Emmahaven (Area C) menjadi ujung jalur tambang Ombilin.'),
  (7003, 7, 'sejarah', 3, NULL, 'Padang ditetapkan sebagai daerah otonom pada 1950-an. Tanggal pembentukan 23 Maret 1956 berdasar UU No. 9 Tahun 1956 tentang Kota-Besar di Sumatera Tengah, yang kini ditegaskan UU No. 55 Tahun 2024.');

-- ---------- konten: budaya (2 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (7101, 7, 'budaya', 1, NULL, 'Identitas Padang dibentuk oleh budaya Minangkabau. Dua legenda terkenal hidup di kota ini: Malin Kundang di Pantai Air Manis dan kisah Siti Nurbaya yang berlatar kawasan Gunung Padang.'),
  (7102, 7, 'budaya', 2, NULL, 'Perayaan hari jadi kota diisi antara lain Festival Siti Nurbaya dan Pawai Telong-Telong di Pantai Cimpago (Agustus 2026). Museum Adityawarman, dijuluki “Taman Mini Sumatera Barat”, menyimpan koleksi budaya dan kesenian Sumatera Barat.');

-- ---------- konten: wisata (6 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (7201, 7, 'wisata', 1, 'Pantai Padang (Taplau)', 'Monumen Merpati Perdamaian dan Taman Muaro Lasak.'),
  (7202, 7, 'wisata', 2, 'Jembatan Siti Nurbaya', 'jembatan ±156 m di atas Sungai Batang Arau, menghubungkan Kota Tua Batang Arau dengan kawasan Gunung Padang.'),
  (7203, 7, 'wisata', 3, 'Gunung Padang', 'bukit ±80 m dengan peninggalan bunker Jepang.'),
  (7204, 7, 'wisata', 4, 'Pantai Air Manis', 'tempat batu Malin Kundang, dengan Pulau Pisang Kecil dan Besar di kejauhan.'),
  (7205, 7, 'wisata', 5, NULL, 'Museum Adityawarman (Jl. Diponegoro No. 10) dan Kota Tua Padang.'),
  (7206, 7, 'wisata', 6, NULL, 'Masjid Raya Sumatera Barat, Pantai Nirwana, Pantai Pasir Jambak, dan Pulau Pasumpahan.');

-- ---------- konten: makanan (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (7301, 7, 'makanan', 1, NULL, 'Nasi Padang, Sate Padang, Soto Padang, Dendeng Balado, dan Asam Pedas.'),
  (7302, 7, 'makanan', 2, NULL, 'Rendang, yang berasal dari Minangkabau, menjadi ikon kuliner Padang.'),
  (7303, 7, 'makanan', 3, NULL, 'Padang menargetkan pengakuan UNESCO Creative Cities Network (kota gastronomi) pada 2027.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (7401, 7, 'fakta', 1, NULL, 'Rendang menduduki peringkat pertama makanan terlezat dunia pada jajak pendapat CNN Go 2011 dan pada 2018 Kementerian Pariwisata menetapkannya sebagai salah satu dari lima hidangan nasional Indonesia.'),
  (7402, 7, 'fakta', 2, NULL, 'Pada 2026 Padang memperingati HJK ke-357.'),
  (7403, 7, 'fakta', 3, NULL, 'Nama Jembatan Siti Nurbaya diambil dari novel karya Marah Rusli.'),
  (7404, 7, 'fakta', 4, NULL, 'Padang adalah salah satu dari empat kota dalam wilayah Warisan Dunia UNESCO Ombilin.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (701, 7, 'UU No. 55/2024'),
  (702, 7, 'DPRD Sumbar'),
  (703, 7, 'InfoPublik'),
  (704, 7, 'RRI'),
  (705, 7, 'Kemenparekraf (Indonesia.Travel)'),
  (706, 7, 'Universitas Andalas (jurnal)'),
  (707, 7, 'Wikipedia');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (701, 7, 1, 1, 'Kota Padang adalah ibu kota provinsi ….', 'D', 'Padang adalah ibu kota Provinsi Sumatera Barat.'),
  (702, 7, 2, 2, 'Jembatan Siti Nurbaya dinamai dari novel karya ….', 'C', 'Novel Siti Nurbaya ditulis Marah Rusli.'),
  (703, 7, 3, 1, 'Batu yang dipercaya sebagai kutukan Malin Kundang berada di Pantai ….', 'D', 'Pantai Air Manis dikenal karena legenda Malin Kundang.'),
  (704, 7, 4, 3, 'Hari jadi Kota Padang diperingati setiap tanggal ….', 'D', 'Hari jadi ditetapkan 7 Agustus 1669.'),
  (705, 7, 5, 2, 'Rendang menempati peringkat pertama makanan terlezat dunia versi jajak pendapat CNN Go pada tahun ….', 'A', 'Pada 2011 rendang berada di peringkat pertama jajak pendapat CNN Go.'),
  (706, 7, 6, 4, 'Hari jadi 7 Agustus 1669 mengenang peristiwa ….', 'A', 'Warga Pauh dan Koto Tangah menyerang dan membakar loji Belanda di Muaro Batang Arau.'),
  (707, 7, 7, 1, 'Motto Kota Padang adalah ….', 'A', 'Saayun Salangkah milik Bukittinggi dan Sabiduak Sadayuang milik Pariaman.'),
  (708, 7, 8, 3, 'Panjang Jembatan Siti Nurbaya di atas Sungai Batang Arau sekitar ….', 'B', 'Jembatan ini membentang sekitar 156 m.'),
  (709, 7, 9, 2, 'Museum Adityawarman di Padang diberi nama dari ….', 'A', 'Museum ini dinamai dari Raja Minangkabau Adityawarman.'),
  (710, 7, 10, 4, 'Pemerintah Kota Padang menargetkan pengakuan UNESCO Creative Cities Network (kota gastronomi) pada tahun ….', 'A', 'RRI melaporkan target pengakuan UCCN pada 2027.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (7011, 701, 'A', 'Riau'),
  (7012, 701, 'B', 'Jambi'),
  (7013, 701, 'C', 'Bengkulu'),
  (7014, 701, 'D', 'Sumatera Barat'),
  (7021, 702, 'A', 'Hamka'),
  (7022, 702, 'B', 'A.A. Navis'),
  (7023, 702, 'C', 'Marah Rusli'),
  (7024, 702, 'D', 'Chairil Anwar'),
  (7031, 703, 'A', 'Gandoriah'),
  (7032, 703, 'B', 'Carocok'),
  (7033, 703, 'C', 'Cimpago'),
  (7034, 703, 'D', 'Air Manis'),
  (7041, 704, 'A', '17 Desember'),
  (7042, 704, 'B', '22 Desember'),
  (7043, 704, 'C', '23 Maret'),
  (7044, 704, 'D', '7 Agustus'),
  (7051, 705, 'A', '2011'),
  (7052, 705, 'B', '2005'),
  (7053, 705, 'C', '2008'),
  (7054, 705, 'D', '2014'),
  (7061, 706, 'A', 'penyerangan loji VOC di Muaro oleh masyarakat Pauh dan Koto Tangah'),
  (7062, 706, 'B', 'pendirian benteng Fort de Kock'),
  (7063, 706, 'C', 'proklamasi PDRI'),
  (7064, 706, 'D', 'peresmian rel Padang–Padang Panjang'),
  (7071, 707, 'A', 'Padang Kota Tercinta'),
  (7072, 707, 'B', 'Saayun Salangkah'),
  (7073, 707, 'C', 'Sabiduak Sadayuang'),
  (7074, 707, 'D', 'Padang Kota Serambi Mekkah'),
  (7081, 708, 'A', '56 meter'),
  (7082, 708, 'B', '156 meter'),
  (7083, 708, 'C', '256 meter'),
  (7084, 708, 'D', '356 meter'),
  (7091, 709, 'A', 'Raja Minangkabau Adityawarman'),
  (7092, 709, 'B', 'pahlawan Perang Padri'),
  (7093, 709, 'C', 'gubernur Belanda'),
  (7094, 709, 'D', 'sastrawan Minang'),
  (7101, 710, 'A', '2027'),
  (7102, 710, 'B', '2025'),
  (7103, 710, 'C', '2026'),
  (7104, 710, 'D', '2030');
