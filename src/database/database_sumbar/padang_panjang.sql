-- =====================================================================
-- padang_panjang.sql  |  Kota Padang Panjang  (kota_id = 1)
-- Jalankan setelah 00_schema.sql dan 01_referensi.sql.
-- File ini aman dijalankan ulang: data lama kota ini dihapus dulu.
-- =====================================================================
USE sumbar_kota;
SET NAMES utf8mb4;

DELETE FROM kota WHERE id = 1;   -- cascade ke semua tabel anak

-- ---------- kota ----------
INSERT INTO kota (id, kode, nama, tagline) VALUES (1, 'padang_panjang', 'Kota Padang Panjang', 'Serambi Mekkah di kaki Marapi dan Singgalang');

-- ---------- profil singkat (1 baris per atribut) ----------
INSERT INTO kota_profil (id, kota_id, urutan, label, nilai) VALUES
  (101, 1, 1, 'Julukan', 'Kota Serambi Mekkah • Kota Hujan • Egypte van Andalas'),
  (102, 1, 2, 'Pembentukan', '23 Maret 1956 (UU No. 8/1956; ditegaskan UU No. 54/2024)'),
  (103, 1, 3, 'Wilayah', '2 kecamatan (Padang Panjang Barat & Timur), ±23 km², ±60 ribu jiwa (estimasi BPS 2025)'),
  (104, 1, 4, 'Letak', 'Dataran tinggi di bawah Gunung Marapi dan Singgalang, ±70 km dari Kota Padang');

-- ---------- julukan (1 baris per julukan) ----------
INSERT INTO julukan (id, kota_id, teks) VALUES
  (101, 1, 'Kota Serambi Mekkah'),
  (102, 1, 'Kota Hujan'),
  (103, 1, 'Egypte van Andalas');

-- ---------- konten: sejarah (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (1001, 1, 'sejarah', 1, NULL, 'Menurut tambo, nama Padang Panjang berasal dari “Tanah Padang nan Panjang Sari Menanti”: sebuah dataran luas berumput yang siap dihuni. Perlahan, warga dari Luhak Tanah Datar dan Luhak Agam menetap di sini.'),
  (1002, 1, 'sejarah', 2, NULL, 'Pada masa kolonial, Padang Panjang menjadi simpul transportasi yang menghubungkan kota-kota pantai barat dengan pedalaman Minangkabau lewat celah Lembah Anai. Jalur kereta api Padang–Padang Panjang yang dibangun Staatsspoorwegen ter Sumatra’s Westkust (sekitar 1891) mempercepat arus barang dan pelajar, terutama mereka yang menuntut ilmu agama di madrasah modern kota ini. Karena peran itulah Belanda menjulukinya Egypte van Andalas.'),
  (1003, 1, 'sejarah', 3, NULL, 'Padang Panjang dibentuk sebagai daerah otonom kota kecil lewat UU No. 8 Tahun 1956 dengan tanggal pembentukan 23 Maret 1956, yang ditegaskan kembali dalam UU No. 54 Tahun 2024. Wilayahnya berupa enclave di tengah Kabupaten Tanah Datar.');

-- ---------- konten: budaya (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (1101, 1, 'budaya', 1, NULL, 'Penduduk aslinya adalah orang Minangkabau; bahasa Minang dipakai sehari-hari, sedangkan bahasa Indonesia dipakai dalam urusan resmi. Karena pernah menjadi pusat dagang dan pendidikan, kota ini juga punya kampung etnis bersejarah seperti Kampung Jawa, Kampung Cina, Kampung Nias, dan Kampung Keling.'),
  (1102, 1, 'budaya', 2, NULL, 'Padang Panjang adalah kota pendidikan. Sumatera Thawalib, Perguruan Diniyyah Puteri, dan Pondok Pesantren Kauman Muhammadiyah berdiri di sini, sementara ISI Padang Panjang menjadi pusat pendidikan seni, khususnya seni Minangkabau dan Melayu. Identitas “Serambi Mekkah” juga diperkuat lewat regulasi daerah, antara lain Peraturan Wali Kota No. 56/2019 tentang badan pengelola Islamic Center Serambi Mekah.'),
  (1103, 1, 'budaya', 3, NULL, 'Kota ini menjadi latar karya sastrawan Hamka, di antaranya Di Bawah Lindungan Ka’bah dan Tenggelamnya Kapal van der Wijck.');

-- ---------- konten: wisata (6 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (1201, 1, 'wisata', 1, 'PDIKM (Pusat Dokumentasi dan Informasi Kebudayaan Minangkabau)', 'museum dan pusat riset yang menyimpan buku, foto, dan arsip budaya Minangkabau.'),
  (1202, 1, 'wisata', 2, 'Minang Fantasi (Mifan)', 'taman air yang berpadu dengan rumah adat Minangkabau.'),
  (1203, 1, 'wisata', 3, 'Desa Wisata Agro Kubu Gadang', 'pengunjung bisa merasakan kehidupan dan tradisi petani Minang.'),
  (1204, 1, 'wisata', 4, 'Masjid Asasi (Sigando)', 'masjid tertua di Padang Panjang.'),
  (1205, 1, 'wisata', 5, 'Stasiun Padang Panjang', 'titik berangkat kereta wisata ke Sawahlunto (±3 jam, menurut Kemenparekraf hanya beroperasi hari Minggu; cek jadwal terbaru).'),
  (1206, 1, 'wisata', 6, 'Wisata religi dan sejarah pendidikan', 'Perguruan Diniyyah Puteri dan Sumatera Thawalib.');

-- ---------- konten: makanan (3 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (1301, 1, 'makanan', 1, 'Sate Padang ala Padang Panjang', 'kuah kental berwarna kuning yang dikembangkan di kota ini.'),
  (1302, 1, 'makanan', 2, 'Pasar Kuliner Padang Panjang', 'pusat jajanan malam, dilaporkan media buka sore hingga dini hari.'),
  (1303, 1, 'makanan', 3, NULL, 'Aneka masakan Minang (nasi Padang, gulai, rendang) yang terasa pas di udara sejuk kota.');

-- ---------- konten: fakta (4 baris) ----------
INSERT INTO konten (id, kota_id, kategori, urutan, judul, isi) VALUES
  (1401, 1, 'fakta', 1, NULL, 'Luasnya hanya ±23 km², salah satu kota terkecil di Sumatera Barat.'),
  (1402, 1, 'fakta', 2, NULL, 'Sejak 2008 dilaporkan menjadi satu-satunya kota di Indonesia tanpa iklan rokok (Wartakota, 2014).'),
  (1403, 1, 'fakta', 3, NULL, 'Stasiun Padang Panjang asli termasuk komponen Warisan Dunia UNESCO Ombilin, dan Padang Panjang adalah satu dari empat kota dalam wilayah properti itu.'),
  (1404, 1, 'fakta', 4, NULL, 'Tokoh yang terkait kota ini antara lain Rahmah el Yunusiyah (pendidikan perempuan), Sutan Sjahrir, dan A.A. Navis. Gatot Soebroto pernah menjalani pendidikan militer di sini pada masa Belanda.');

-- ---------- sumber (1 baris per sumber) ----------
INSERT INTO sumber (id, kota_id, teks) VALUES
  (101, 1, 'UU No. 54/2024'),
  (102, 1, 'Wikipedia (merangkum data BPS & Kemenparekraf)'),
  (103, 1, 'Kemenparekraf'),
  (104, 1, 'GNFI'),
  (105, 1, 'UNESCO WHC');

-- ---------- soal kuis (10 soal) ----------
INSERT INTO soal (id, kota_id, nomor, level, pertanyaan, jawaban_benar, pembahasan) VALUES
  (101, 1, 1, 1, 'Julukan Kota Padang Panjang yang berkaitan dengan perannya sebagai pusat pendidikan Islam adalah ….', 'D', 'Padang Panjang berjuluk Kota Serambi Mekkah, juga Kota Hujan dan Egypte van Andalas.'),
  (102, 1, 2, 2, 'Padang Panjang terletak di dataran tinggi di bawah dua gunung berapi, yaitu ….', 'B', 'Kota ini berada di dataran tinggi di bawah Gunung Marapi dan Singgalang sehingga berhawa sejuk.'),
  (103, 1, 3, 1, 'Kota Padang Panjang terdiri atas berapa kecamatan?', 'C', 'UU No. 54/2024: dua kecamatan, yaitu Padang Panjang Barat dan Padang Panjang Timur.'),
  (104, 1, 4, 3, 'Tokoh pendidikan perempuan asal Padang Panjang yang dikenal lewat Perguruan Diniyyah Puteri adalah ….', 'A', 'Rahmah el Yunusiyah adalah aktivis pendidikan perempuan asal Padang Panjang; Rohana Kudus berasal dari Koto Gadang, Bukittinggi.'),
  (105, 1, 5, 2, 'Julukan kolonial “Egypte van Andalas” diberikan karena Padang Panjang berperan sebagai ….', 'A', 'Banyaknya madrasah dan pesantren modern membuat kota ini dijuluki Mesir dari Andalas (Sumatra).'),
  (106, 1, 6, 4, 'Berdasarkan UU No. 54 Tahun 2024, tanggal pembentukan Kota Padang Panjang adalah ….', 'D', 'Pasal 2 UU 54/2024 menyatakan 23 Maret 1956 sebagai tanggal pembentukan (berdasarkan UU No. 8/1956).'),
  (107, 1, 7, 1, 'Institut seni terkenal yang berada di Padang Panjang adalah ….', 'C', 'ISI Padang Panjang adalah pusat pendidikan seni Minangkabau dan Melayu, satu-satunya perguruan tinggi negeri di kota ini.'),
  (108, 1, 8, 3, 'Masjid tertua di Padang Panjang yang berlokasi di Sigando bernama ….', 'B', 'Masjid Asasi di Sigando disebut sebagai masjid tertua di Padang Panjang.'),
  (109, 1, 9, 2, 'PDIKM di Padang Panjang adalah singkatan dari ….', 'D', 'PDIKM adalah museum dan pusat riset budaya Minangkabau milik pemerintah.'),
  (110, 1, 10, 4, 'Properti Warisan Dunia UNESCO Ombilin berada di empat kota. Keempatnya adalah ….', 'D', 'Keputusan UNESCO menyebut tiga kabupaten dan empat kota; empat kota itu adalah Sawahlunto, Solok, Padang Panjang, dan Padang.');

-- ---------- opsi jawaban A-D (40 baris) ----------
INSERT INTO opsi_jawaban (id, soal_id, huruf, teks) VALUES
  (1011, 101, 'A', 'Kota Beras'),
  (1012, 101, 'B', 'Kota Tambang Batu Bara'),
  (1013, 101, 'C', 'Kota Randang'),
  (1014, 101, 'D', 'Kota Serambi Mekkah'),
  (1021, 102, 'A', 'Kerinci dan Talang'),
  (1022, 102, 'B', 'Marapi dan Singgalang'),
  (1023, 102, 'C', 'Dempo dan Kaba'),
  (1024, 102, 'D', 'Sibayak dan Sinabung'),
  (1031, 103, 'A', '3 kecamatan'),
  (1032, 103, 'B', '4 kecamatan'),
  (1033, 103, 'C', '2 kecamatan'),
  (1034, 103, 'D', '5 kecamatan'),
  (1041, 104, 'A', 'Rahmah el Yunusiyah'),
  (1042, 104, 'B', 'Rohana Kudus'),
  (1043, 104, 'C', 'Dewi Sartika'),
  (1044, 104, 'D', 'Cut Nyak Dhien'),
  (1051, 105, 'A', 'pusat pendidikan Islam'),
  (1052, 105, 'B', 'pusat pertambangan batu bara'),
  (1053, 105, 'C', 'pelabuhan ekspor rempah'),
  (1054, 105, 'D', 'pusat perkebunan teh'),
  (1061, 106, 'A', '7 Agustus 1669'),
  (1062, 106, 'B', '16 Desember 1970'),
  (1063, 106, 'C', '10 April 2002'),
  (1064, 106, 'D', '23 Maret 1956'),
  (1071, 107, 'A', 'ISI Denpasar'),
  (1072, 107, 'B', 'ISI Surakarta'),
  (1073, 107, 'C', 'ISI Padang Panjang'),
  (1074, 107, 'D', 'Institut Kesenian Jakarta'),
  (1081, 108, 'A', 'Masjid Raya Sumatera Barat'),
  (1082, 108, 'B', 'Masjid Asasi'),
  (1083, 108, 'C', 'Masjid Tuo Koto Nan Ampek'),
  (1084, 108, 'D', 'Masjid Agung Al-Muhsinin'),
  (1091, 109, 'A', 'Pusat Dokumentasi dan Industri Kerajinan Minangkabau'),
  (1092, 109, 'B', 'Pusat Data dan Informasi Kepariwisataan Minangkabau'),
  (1093, 109, 'C', 'Pusat Pendidikan dan Informasi Kesenian Melayu'),
  (1094, 109, 'D', 'Pusat Dokumentasi dan Informasi Kebudayaan Minangkabau'),
  (1101, 110, 'A', 'Sawahlunto, Bukittinggi, Payakumbuh, dan Pariaman'),
  (1102, 110, 'B', 'Sawahlunto, Solok, Bukittinggi, dan Pariaman'),
  (1103, 110, 'C', 'Sawahlunto, Padang Panjang, Payakumbuh, dan Padang'),
  (1104, 110, 'D', 'Sawahlunto, Solok, Padang Panjang, dan Padang');
