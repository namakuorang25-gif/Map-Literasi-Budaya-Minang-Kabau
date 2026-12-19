-- =====================================================================
-- bukittinggi.sql  |  Kota Bukittinggi  (kota_id = 2)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 2;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (2, 'bukittinggi', 'Kota Bukittinggi', 'Parijs van Sumatra dan ibu kota darurat Republik');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (201, 2, 1, 'Julukan', 'Kota Wisata • Parijs van Sumatra • nama lama Fort de Kock'),
  (202, 2, 2, 'Motto', 'Saayun Salangkah'),
  (203, 2, 3, 'Hari lahir / Pembentukan', '22 Desember 1784 (hari lahir kota) • 23 Maret 1956 (UU No. 9/1956 Kota-Besar; ditegaskan UU No. 53/2024)'),
  (204, 2, 4, 'Wilayah', '3 kecamatan, 24 kelurahan, 25,24 km², ±124 ribu jiwa (BPS 2023)'),
  (205, 2, 5, 'Letak', '930 mdpl, suhu 16,1–24,9 °C, ±90 km dari Padang');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (201, 2, 'Kota Wisata'),
  (202, 2, 'Parijs van Sumatra'),
  (203, 2, 'nama lama Fort de Kock');

-- ---------- konten: sejarah (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (2001, 2, 'sejarah', 1, NULL, 'Bukittinggi bermula sebagai pasar (pekan) bagi masyarakat Agam Tuo. Pemerintah kota menetapkan 22 Desember 1784 sebagai hari lahirnya.'),
  (2002, 2, 'sejarah', 2, NULL, 'Pada 1825, di tengah Perang Padri, Belanda mendirikan benteng di Bukit Jirek yang kemudian dinamai Fort de Kock, sesuai nama Hendrik Merkus de Kock. Nama itu lalu melekat pada kota yang tumbuh di sekitarnya. Kweekschool (sekolah guru) pertama di Sumatra didirikan di sini pada 1856, dan jalur kereta api yang menghubungkan Bukittinggi dengan Payakumbuh dan Padang dibangun pada 1891–1894.'),
  (2003, 2, 'sejarah', 3, NULL, 'Pada masa pendudukan Jepang, Bukittinggi menjadi markas Angkatan Darat ke-25 (dipindah dari Singapura pada April 1943 hingga Jepang menyerah pada Agustus 1945).'),
  (2004, 2, 'sejarah', 4, NULL, 'Pada 19 Desember 1948, setelah Yogyakarta jatuh ke tangan Belanda, Bukittinggi ditunjuk sebagai ibu kota negara melalui Pemerintahan Darurat Republik Indonesia (PDRI). Peristiwa ini kemudian ditetapkan sebagai Hari Bela Negara (Keppres 18 Desember 2006). Kota ini resmi bernama Bukittinggi pada 1949 dan menjadi ibu kota Provinsi Sumatera Tengah pada 1950–1957.');

-- ---------- konten: budaya (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (2101, 2, 'budaya', 1, NULL, 'Bukittinggi berada di wilayah budaya Agam Tuo, Minangkabau. Pasar Atas dan Pasar Bawah menjadi pusat perdagangan tradisional, dan bendi (kereta kuda) masih beroperasi, terutama untuk wisatawan.'),
  (2102, 2, 'budaya', 2, NULL, 'Dari Bukittinggi lahir Mohammad Hatta dan Assaat. Nagari Koto Gadang di sisi barat daya kota melahirkan banyak tokoh nasional, di antaranya Sutan Sjahrir, Agus Salim, Rohana Kudus, dan Emil Salim.'),
  (2103, 2, 'budaya', 3, NULL, 'Museum Rumah Adat Baanjuang di Taman Bundo Kanduang menampilkan replika rumah gadang lengkap dengan koleksi budaya Minangkabau.');

-- ---------- konten: wisata (7 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (2201, 2, 'wisata', 1, 'Jam Gadang (1926)', 'menara jam setinggi 26 m di Taman Sabai Nan Aluih, titik pusat kota.'),
  (2202, 2, 'wisata', 2, 'Benteng Fort de Kock dan Jembatan Limpapeh', 'terhubung ke Taman Bundo Kanduang (kebun binatang dan Museum Rumah Adat Baanjuang).'),
  (2203, 2, 'wisata', 3, 'Ngarai Sianok', 'ngarai (lembah curam) yang menjadi lanskap paling ikonik kota.'),
  (2204, 2, 'wisata', 4, 'Lobang Jepang', 'jaringan bunker dan terowongan peninggalan Perang Dunia II.'),
  (2205, 2, 'wisata', 5, 'Janjang Koto Gadang (“Great Wall Koto Gadang”)', 'tangga ratusan anak tangga menuju Taman Panorama dan Nagari Koto Gadang.'),
  (2206, 2, 'wisata', 6, NULL, 'Museum Rumah Kelahiran Bung Hatta dan Pasar Atas.'),
  (2207, 2, 'wisata', 7, 'Dekat kota', 'Danau Maninjau.');

-- ---------- konten: makanan (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (2301, 2, 'makanan', 1, 'Nasi Kapau', 'nasi dengan aneka lauk khas Nagari Kapau, dilayani “uni kapau” dari balik meja tinggi; sentra terkenalnya di Los Lambuang, Pasar Atas.'),
  (2302, 2, 'makanan', 2, 'Itiak Lado Mudo', 'bebek bumbu cabai hijau, terkenal di sekitar Ngarai Sianok.'),
  (2303, 2, 'makanan', 3, 'Karupuak Sanjai', 'keripik singkong, oleh-oleh khas Bukittinggi.'),
  (2304, 2, 'makanan', 4, NULL, 'Ampiang Dadiah, Es Tebak (Pasar Bawah), Bika Talago, dan Galamai.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (2401, 2, 'fakta', 1, NULL, 'Tahun 2026 adalah satu abad Jam Gadang. Menara ini hadiah Ratu Wilhelmina untuk controleur Fort de Kock, memiliki empat muka jam berdiameter 80 cm, dan atapnya berubah tiga kali (awalnya bulat dengan patung ayam jantan).'),
  (2402, 2, 'fakta', 2, NULL, 'Hari Bela Negara 19 Desember berakar pada peristiwa PDRI di Bukittinggi.'),
  (2403, 2, 'fakta', 3, NULL, 'Bukittinggi adalah enclave di tengah Kabupaten Agam (dulu ibu kota kabupaten itu hingga 1998) dan berkembar dengan Seremban, Malaysia.'),
  (2404, 2, 'fakta', 4, NULL, 'Bukittinggi memiliki PDRB terbesar kedua di Sumatera Barat setelah Padang.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (201, 2, 'UU No. 53/2024'),
  (202, 2, 'Kemendagri (PPID)'),
  (203, 2, 'Wikipedia (data BPS)'),
  (204, 2, 'ANTARA'),
  (205, 2, 'CNN Indonesia'),
  (206, 2, 'GNFI');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (201, 2, 1, 1, 'Menara jam yang menjadi ikon Kota Bukittinggi bernama ….', 'B', 'Jam Gadang berarti “jam besar” dalam bahasa Minangkabau.'),
  (202, 2, 2, 2, 'Jam Gadang dibangun pada tahun … sebagai hadiah dari Ratu Wilhelmina.', 'B', 'Jam Gadang selesai pada 1926; tahun 2026 diperingati sebagai satu abad.'),
  (203, 2, 3, 1, 'Pada masa kolonial Belanda, Bukittinggi disebut ….', 'D', 'Nama Fort de Kock berasal dari benteng Belanda yang dibangun pada 1825.'),
  (204, 2, 4, 3, 'Tinggi menara Jam Gadang adalah sekitar ….', 'B', 'Jam Gadang setinggi 26 m dengan empat muka jam berdiameter 80 cm.'),
  (205, 2, 5, 2, 'Julukan Bukittinggi pada masa kolonial adalah ….', 'B', 'Bukittinggi dijuluki Parijs van Sumatra; Egypte van Andalas adalah julukan Padang Panjang.'),
  (206, 2, 6, 4, 'Hari lahir Kota Bukittinggi ditetapkan pada tanggal ….', 'B', 'Pemerintah kota menetapkan 22 Desember 1784 sebagai hari lahir kota.'),
  (207, 2, 7, 1, 'Proklamator kemerdekaan Indonesia yang lahir di Bukittinggi adalah ….', 'C', 'Mohammad Hatta lahir di Bukittinggi; rumah kelahirannya kini menjadi museum.'),
  (208, 2, 8, 3, 'Pada 19 Desember 1948 Bukittinggi menjadi pusat pemerintahan Indonesia melalui ….', 'C', 'PDRI berpusat di Bukittinggi setelah Yogyakarta jatuh; PRRI baru diproklamasikan pada 1958.'),
  (209, 2, 9, 2, 'Nasi Kapau, kuliner ikonik Bukittinggi, berasal dari nagari bernama ….', 'C', 'Nasi Kapau berasal dari Nagari Kapau di dekat Bukittinggi.'),
  (210, 2, 10, 4, 'Kweekschool (sekolah guru) pertama di Sumatra didirikan di Bukittinggi pada tahun ….', 'C', 'Kweekschool dibuka pada 1856 sebagai bagian dari kebijakan pendidikan bagi penduduk pribumi.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (2011, 201, 'A', 'Menara Jam Bukik'),
  (2012, 201, 'B', 'Jam Gadang'),
  (2013, 201, 'C', 'Tugu Khatulistiwa'),
  (2014, 201, 'D', 'Monumen Merpati Perdamaian'),
  (2021, 202, 'A', '1825'),
  (2022, 202, 'B', '1926'),
  (2023, 202, 'C', '1856'),
  (2024, 202, 'D', '1948'),
  (2031, 203, 'A', 'Emmahaven'),
  (2032, 203, 'B', 'Fort van den Bosch'),
  (2033, 203, 'C', 'Fort Marlborough'),
  (2034, 203, 'D', 'Fort de Kock'),
  (2041, 204, 'A', '16 meter'),
  (2042, 204, 'B', '26 meter'),
  (2043, 204, 'C', '36 meter'),
  (2044, 204, 'D', '46 meter'),
  (2051, 205, 'A', 'Egypte van Andalas'),
  (2052, 205, 'B', 'Parijs van Sumatra'),
  (2053, 205, 'C', 'Kota Serambi Madinah'),
  (2054, 205, 'D', 'Venetië van Sumatra'),
  (2061, 206, 'A', '22 Desember 1948'),
  (2062, 206, 'B', '22 Desember 1784'),
  (2063, 206, 'C', '19 Desember 1948'),
  (2064, 206, 'D', '17 Agustus 1945'),
  (2071, 207, 'A', 'Soekarno'),
  (2072, 207, 'B', 'Ki Hajar Dewantara'),
  (2073, 207, 'C', 'Mohammad Hatta'),
  (2074, 207, 'D', 'Mohammad Yamin'),
  (2081, 208, 'A', 'PRRI'),
  (2082, 208, 'B', 'RIS (Republik Indonesia Serikat)'),
  (2083, 208, 'C', 'PDRI (Pemerintahan Darurat Republik Indonesia)'),
  (2084, 208, 'D', 'BFO'),
  (2091, 209, 'A', 'Koto Gadang'),
  (2092, 209, 'B', 'Sianok'),
  (2093, 209, 'C', 'Kapau'),
  (2094, 209, 'D', 'Gadut'),
  (2101, 210, 'A', '1825'),
  (2102, 210, 'B', '1891'),
  (2103, 210, 'C', '1856'),
  (2104, 210, 'D', '1926');
