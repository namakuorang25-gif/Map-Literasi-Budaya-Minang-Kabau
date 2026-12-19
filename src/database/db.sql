
CREATE DATABASE db_map_literasi_minangkabau;

USE db_map_literasi_minangkabau;

-- TABEL KOTA
CREATE TABLE kota (
    id_kota INT AUTO_INCREMENT PRIMARY KEY,
    nama_kota VARCHAR(100) NOT NULL,
    deskripsi TEXT
);

-- TABEL SEJARAH KOTA
CREATE TABLE sejarah_kota (
    id_sejarah INT AUTO_INCREMENT PRIMARY KEY,
    id_kota INT NOT NULL,
    judul VARCHAR(200) NOT NULL,
    periode VARCHAR(100),
    subjudul VARCHAR(255),
    ringkasan TEXT,
    isi TEXT NOT NULL,
    poin_penting TEXT,
    urutan INT NOT NULL,

    FOREIGN KEY (id_kota)
    REFERENCES kota(id_kota)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- TABEL FUN FACT KOTA
CREATE TABLE fun_fact_kota (
    id_fun_fact INT AUTO_INCREMENT PRIMARY KEY,
    id_kota INT NOT NULL,
    judul VARCHAR(200) NOT NULL,
    deskripsi TEXT NOT NULL,
    urutan INT NOT NULL,

    FOREIGN KEY (id_kota)
    REFERENCES kota(id_kota)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT INTO kota (nama_kota, deskripsi)
VALUES (
    'Kota Padang',
    'Kota Padang merupakan ibu kota Provinsi Sumatera Barat yang terletak di pesisir barat Pulau Sumatera. Kota ini memiliki sejarah perdagangan, budaya Minangkabau, serta perkembangan masyarakat pesisir yang panjang.'
);

INSERT INTO sejarah_kota
(id_kota, judul, periode, subjudul, ringkasan, isi, poin_penting, urutan)
VALUES

(1,
'Asal Usul Kota Padang',
'Sebelum abad ke-17',
'Padang bukan kota yang lahir karena Belanda.',
'Padang telah menjadi kawasan permukiman dan perdagangan masyarakat pesisir sebelum kedatangan bangsa Eropa.',
'Kawasan Padang telah dihuni masyarakat yang menjalankan aktivitas sebagai nelayan, petani garam, dan pedagang. Dalam perkembangan masyarakat Minangkabau, Padang juga dikenal sebagai salah satu kawasan rantau. Posisinya di pesisir barat menjadikannya penghubung antara masyarakat pedalaman Minangkabau dengan dunia perdagangan maritim.',
'- Padang merupakan kawasan rantau Minangkabau.\n- Masyarakat pesisir telah menjalankan kegiatan ekonomi sebelum kolonialisme.\n- Hubungan perdagangan dengan pedalaman menjadi faktor penting perkembangan kawasan.',
1),

(1,
'Kedatangan Belanda dan VOC',
'1660–1677',
'Awalnya berdagang, kemudian memperluas kekuasaan.',
'Belanda mulai memperoleh pengaruh di Padang melalui kepentingan perdagangan.',
'Pada 1660, Belanda mulai memperoleh pengaruh di Padang melalui perjanjian dengan penguasa setempat. Pada 1667, Belanda membangun loji sebagai pusat perdagangan dan pertahanan. Kehadiran VOC semakin memperkuat posisi Padang sebagai kawasan strategis dalam perdagangan di pesisir barat Sumatera.',
'- VOC merupakan perusahaan dagang Belanda.\n- Loji digunakan sebagai pusat perdagangan sekaligus pertahanan.\n- Kepentingan perdagangan menjadi salah satu alasan Belanda memperkuat kekuasaannya.',
2),

(1,
'Perlawanan terhadap VOC',
'7 Agustus 1669',
'Tanggal yang menjadi dasar hari jadi Kota Padang.',
'Serangan masyarakat Pauh dan Koto Tangah terhadap loji Belanda menjadi peristiwa penting dalam sejarah Padang.',
'Pada 7 Agustus 1669, terjadi serangan masyarakat Pauh dan Koto Tangah terhadap loji Belanda di kawasan Batang Arau. Peristiwa ini berkaitan dengan penolakan terhadap dominasi dan monopoli perdagangan VOC. Tanggal tersebut kemudian dijadikan dasar penetapan hari jadi Kota Padang berdasarkan SK Wali Kotamadya Padang No. 188.452.25/SK-ESK/1986.',
'- Terjadi perlawanan masyarakat Pauh dan Koto Tangah.\n- Loji Belanda berada di kawasan Batang Arau.\n- 7 Agustus 1669 ditetapkan sebagai hari jadi Kota Padang.',
3),

(1,
'Padang Diperebutkan Bangsa Eropa',
'1784–1795',
'Belanda, Prancis, dan Inggris pernah terlibat dalam sejarah kekuasaan Padang.',
'Padang mengalami pergantian kekuasaan akibat persaingan bangsa-bangsa Eropa.',
'Pada 1784, Padang menjadi pusat kedudukan dan perdagangan Belanda di Sumatera Barat. Pada 1793, François Thomas Le Même, seorang tokoh Prancis, pernah menyerbu dan menguasai Padang. Dua tahun kemudian, pada 1795, Inggris mengambil alih Padang.',
'- Padang memiliki posisi strategis dalam perdagangan internasional.\n- Kekuasaan kolonial di Padang mengalami pergantian.\n- Peristiwa tersebut memperlihatkan persaingan kekuatan Eropa di kawasan Sumatera.',
4),

(1,
'Padang Menjadi Pusat Pemerintahan',
'1819–1837',
'Dari pusat perdagangan menjadi pusat administrasi.',
'Belanda kembali memperkuat pengaruhnya dan mengembangkan Padang sebagai pusat pemerintahan.',
'Belanda kembali memperkuat pengaruhnya di Padang pada 1819. Setelah perkembangan administrasi kolonial, pada 1837 Padang menjadi pusat pemerintahan wilayah Pesisir Barat Sumatera atau Sumatra''s Westkust. Perubahan ini membuat Padang semakin penting, tidak hanya sebagai pusat perdagangan, tetapi juga pusat administrasi pemerintahan kolonial.',
'- Belanda kembali memperkuat pengaruhnya pada 1819.\n- Padang menjadi pusat pemerintahan Sumatra''s Westkust pada 1837.\n- Peran Padang berkembang dari perdagangan ke administrasi pemerintahan.',
5),

(1,
'Padang pada Masa Pendudukan Jepang',
'1942–1945',
'Perubahan besar dalam kehidupan masyarakat.',
'Pendudukan Jepang mengubah sistem pemerintahan dan kehidupan masyarakat Padang.',
'Pada Maret 1942, Belanda meninggalkan Padang dan Jepang mulai menduduki kawasan tersebut. Pendudukan Jepang membawa perubahan besar dalam sistem pemerintahan, kehidupan masyarakat, dan aktivitas ekonomi. Setelah Proklamasi Kemerdekaan Indonesia pada 17 Agustus 1945, kabar kemerdekaan baru diterima masyarakat Padang sekitar akhir Agustus 1945.',
'- Jepang mulai menduduki Padang pada Maret 1942.\n- Pendudukan membawa perubahan dalam pemerintahan dan ekonomi.\n- Kabar kemerdekaan diterima masyarakat Padang sekitar akhir Agustus 1945.',
6),

(1,
'Padang dalam Perjuangan Kemerdekaan',
'1945–1949',
'Bagindo Aziz Chan: Wali Kota yang gugur dalam perjuangan.',
'Bagindo Aziz Chan menjadi salah satu tokoh penting dalam perjuangan mempertahankan kemerdekaan Indonesia.',
'Bagindo Aziz Chan merupakan Wali Kota Padang yang menjabat pada 1946–1947. Beliau dikenal sebagai salah satu tokoh penting dalam perjuangan mempertahankan kemerdekaan Indonesia. Pada 19 Juli 1947, beliau gugur dalam perjuangan melawan Belanda. Perjuangannya menjadikan nama Bagindo Aziz Chan sebagai bagian penting dari sejarah kepemimpinan dan patriotisme masyarakat Padang.',
'- Bagindo Aziz Chan menjabat sebagai Wali Kota Padang pada 1946–1947.\n- Beliau gugur pada 19 Juli 1947.\n- Perjuangannya menjadi bagian penting sejarah Kota Padang.',
7),

(1,
'Padang Menjadi Ibu Kota Sumatera Barat',
'1950–sekarang',
'Berkembang menjadi pusat pemerintahan dan aktivitas masyarakat.',
'Padang berkembang menjadi ibu kota sekaligus pusat pemerintahan, pendidikan, perdagangan, dan pariwisata Sumatera Barat.',
'Setelah Indonesia merdeka, Padang mengalami perkembangan administrasi dan pembangunan. Pada 1958, Padang secara de facto menjadi ibu kota Provinsi Sumatera Barat. Kedudukannya sebagai ibu kota kemudian memiliki dasar hukum melalui UU No. 5 Tahun 1974. Perluasan wilayah administratif pada 1980 menjadikan Padang berkembang jauh melampaui kawasan kota lamanya. Kini Padang menjadi pusat pemerintahan, pendidikan, perdagangan, dan pariwisata Sumatera Barat.',
'- Padang menjadi ibu kota de facto pada 1958.\n- Kedudukan ibu kota memperoleh dasar hukum melalui UU No. 5 Tahun 1974.\n- Wilayah administratif diperluas pada 1980.',
8);

INSERT INTO fun_fact_kota
(id_kota, judul, deskripsi, urutan)
VALUES

(1,
'Padang memiliki 19 pulau kecil!',
'Wilayah Kota Padang tidak hanya terdiri dari daratan Pulau Sumatera. Pemerintah Kota Padang mencatat terdapat 19 pulau kecil dalam wilayah administratifnya. Beberapa di antaranya adalah Pulau Bintangur, Pulau Sikuai, dan Pulau Toran. Pulau Bintangur merupakan yang terbesar berdasarkan data profil kependudukan pemerintah kota tahun 2022.',
1),

(1,
'Kota Padang memiliki 21 sungai!',
'Padang memiliki lima sungai besar dan 16 sungai kecil. Salah satu sungai terpanjangnya adalah Batang Kandis, dengan panjang sekitar 20 kilometer. Sungai-sungai ini memiliki peran dalam kehidupan masyarakat, mulai dari drainase alami hingga aktivitas ekonomi dan sejarah permukiman.',
2),

(1,
'Padang memiliki pantai sepanjang lebih dari 68 kilometer!',
'Wilayah Padang membentang dari utara ke selatan dengan garis pantai sekitar 68,126 kilometer. Kombinasi kawasan pesisir, perbukitan, dan pegunungan membuat kondisi geografis Padang cukup beragam. Jadi, Padang bukan hanya kota pantai.',
3),

(1,
'Padang pernah dikuasai seorang bajak laut Prancis!',
'Pada 1793, Padang pernah dijarah dan dikuasai François Thomas Le Même, seorang tokoh Prancis yang bermarkas di Mauritius. Kisah ini tercatat dalam halaman sejarah resmi Pemerintah Kota Padang. Sejarah Padang ternyata juga bersinggungan dengan tokoh dari Eropa yang dikenal sebagai bajak laut.',
4),

(1,
'Padang pernah menjadi wilayah kekuasaan Inggris!',
'Setelah peristiwa penjarahan pada 1793, Inggris mengambil alih Padang pada 1795. Belanda kemudian kembali mengklaim kawasan tersebut pada 1819. Pergantian kekuasaan ini memperlihatkan betapa strategisnya Padang dalam persaingan perdagangan dan kolonialisme di kawasan Sumatera.',
5),

(1,
'Padang merupakan kota dengan banyak jejak budaya!',
'Perdagangan pada masa lalu membuat Padang menjadi tempat pertemuan berbagai kelompok masyarakat. Jejak keberadaan masyarakat Minangkabau, Tionghoa, India, Arab, dan Eropa masih dapat ditemukan dalam sejarah kawasan dan peninggalan bangunannya. Contohnya Kampung Pondok sebagai jejak komunitas Tionghoa, Masjid Muhammadan sebagai jejak komunitas India Muslim, dan Kota Tua sebagai peninggalan perkembangan perdagangan serta administrasi kolonial.',
6),

(1,
'Bagindo Aziz Chan baru dianugerahi gelar Pahlawan Nasional pada 2005!',
'Bagindo Aziz Chan gugur pada 19 Juli 1947 ketika mempertahankan kemerdekaan Indonesia. Namun, gelar Pahlawan Nasional baru diberikan kepadanya pada 9 November 2005. Artinya, pengakuan resmi sebagai Pahlawan Nasional datang puluhan tahun setelah perjuangannya.',
7),

(1,
'Ada hubungan sastra antara Padang dan Jembatan Siti Nurbaya!',
'Nama Jembatan Siti Nurbaya terinspirasi dari tokoh dalam novel Sitti Nurbaya karya Marah Rusli yang diterbitkan pada 1922. Novel ini merupakan salah satu karya penting dalam sejarah sastra Indonesia. Nama tersebut membuat sebuah infrastruktur kota memiliki hubungan dengan warisan sastra.',
8);


-- =========================================================
-- BAGIAN 2: TABEL FITUR KUIS DAN PASPOR DIGITAL
-- =========================================================

-- 4. TABEL PESERTA
CREATE TABLE peserta (
    id_peserta INT AUTO_INCREMENT PRIMARY KEY,
    kode_paspor VARCHAR(30) NOT NULL UNIQUE,
    nama_peserta VARCHAR(100) NOT NULL,
    tanggal_daftar DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 5. TABEL TINGKAT KESULITAN
CREATE TABLE tingkat_kesulitan (
    id_tingkat INT AUTO_INCREMENT PRIMARY KEY,
    nama_tingkat VARCHAR(30) NOT NULL UNIQUE
);

-- 6. TABEL KUIS
CREATE TABLE kuis (
    id_kuis INT AUTO_INCREMENT PRIMARY KEY,
    id_kota INT NOT NULL,
    id_tingkat INT NOT NULL,
    judul_kuis VARCHAR(150) NOT NULL,
    deskripsi TEXT,

    CONSTRAINT fk_kuis_kota
        FOREIGN KEY (id_kota)
        REFERENCES kota(id_kota)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_kuis_tingkat
        FOREIGN KEY (id_tingkat)
        REFERENCES tingkat_kesulitan(id_tingkat)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 7. TABEL PERTANYAAN KUIS
CREATE TABLE pertanyaan_kuis (
    id_pertanyaan INT AUTO_INCREMENT PRIMARY KEY,
    id_kuis INT NOT NULL,
    pertanyaan TEXT NOT NULL,
    penjelasan TEXT,
    urutan INT NOT NULL,

    CONSTRAINT unik_urutan_pertanyaan
        UNIQUE (id_kuis, urutan),

    CONSTRAINT fk_pertanyaan_kuis
        FOREIGN KEY (id_kuis)
        REFERENCES kuis(id_kuis)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 8. TABEL PILIHAN JAWABAN
CREATE TABLE pilihan_jawaban (
    id_pilihan INT AUTO_INCREMENT PRIMARY KEY,
    id_pertanyaan INT NOT NULL,
    teks_pilihan VARCHAR(255) NOT NULL,
    is_benar BOOLEAN NOT NULL DEFAULT FALSE,

    -- Dibutuhkan sebagai target foreign key gabungan
    -- agar pilihan harus berasal dari pertanyaan yang sama.
    CONSTRAINT unik_pilihan_pertanyaan
        UNIQUE (id_pilihan, id_pertanyaan),

    CONSTRAINT fk_pilihan_pertanyaan
        FOREIGN KEY (id_pertanyaan)
        REFERENCES pertanyaan_kuis(id_pertanyaan)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 9. TABEL PERCOBAAN KUIS
CREATE TABLE percobaan_kuis (
    id_percobaan INT AUTO_INCREMENT PRIMARY KEY,
    id_peserta INT NOT NULL,
    id_kuis INT NOT NULL,
    tanggal_mulai DATETIME DEFAULT CURRENT_TIMESTAMP,
    tanggal_selesai DATETIME,

    CONSTRAINT fk_percobaan_peserta
        FOREIGN KEY (id_peserta)
        REFERENCES peserta(id_peserta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_percobaan_kuis
        FOREIGN KEY (id_kuis)
        REFERENCES kuis(id_kuis)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 10. TABEL JAWABAN PESERTA
CREATE TABLE jawaban_peserta (
    id_jawaban INT AUTO_INCREMENT PRIMARY KEY,
    id_percobaan INT NOT NULL,
    id_pertanyaan INT NOT NULL,
    id_pilihan INT NOT NULL,

    -- Satu pertanyaan hanya dijawab sekali dalam satu percobaan.
    CONSTRAINT unik_jawaban_percobaan
        UNIQUE (id_percobaan, id_pertanyaan),

    CONSTRAINT fk_jawaban_percobaan
        FOREIGN KEY (id_percobaan)
        REFERENCES percobaan_kuis(id_percobaan)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    -- Memastikan pilihan jawaban memang milik pertanyaan tersebut.
    CONSTRAINT fk_jawaban_pilihan_pertanyaan
        FOREIGN KEY (id_pilihan, id_pertanyaan)
        REFERENCES pilihan_jawaban(id_pilihan, id_pertanyaan)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 11. TABEL STEMPEL
CREATE TABLE stempel (
    id_stempel INT AUTO_INCREMENT PRIMARY KEY,
    id_kota INT NOT NULL,
    nama_stempel VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    skor_minimum INT NOT NULL DEFAULT 80,

    CONSTRAINT fk_stempel_kota
        FOREIGN KEY (id_kota)
        REFERENCES kota(id_kota)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 12. TABEL STEMPEL PESERTA
CREATE TABLE stempel_peserta (
    id_stempel_peserta INT AUTO_INCREMENT PRIMARY KEY,
    id_peserta INT NOT NULL,
    id_stempel INT NOT NULL,
    id_percobaan INT NOT NULL,
    tanggal_diperoleh DATETIME DEFAULT CURRENT_TIMESTAMP,

    -- Peserta hanya dapat memperoleh stempel yang sama satu kali.
    CONSTRAINT unik_stempel_peserta
        UNIQUE (id_peserta, id_stempel),

    CONSTRAINT fk_stempel_peserta
        FOREIGN KEY (id_peserta)
        REFERENCES peserta(id_peserta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_stempel_diperoleh
        FOREIGN KEY (id_stempel)
        REFERENCES stempel(id_stempel)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_stempel_percobaan
        FOREIGN KEY (id_percobaan)
        REFERENCES percobaan_kuis(id_percobaan)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


-- =========================================================
-- BAGIAN 3: DATA AWAL FITUR KUIS DAN PASPOR DIGITAL
-- =========================================================

-- Data tingkat kesulitan
INSERT INTO tingkat_kesulitan (nama_tingkat)
VALUES
('Mudah'),
('Menengah'),
('Sulit');

-- Data kuis Kota Padang
INSERT INTO kuis (
    id_kota,
    id_tingkat,
    judul_kuis,
    deskripsi
)
SELECT
    kota.id_kota,
    tingkat_kesulitan.id_tingkat,
    'Seberapa Tahu Kamu tentang Kota Padang?',
    'Uji pengetahuanmu tentang sejarah, budaya, geografis, dan fakta menarik Kota Padang. Selesaikan tantangan untuk mendapatkan stempel paspor literasi digitalmu!'
FROM kota
CROSS JOIN tingkat_kesulitan
WHERE kota.nama_kota = 'Kota Padang';



-- =========================================================
-- BAGIAN 3A: BANK PERTANYAAN BERDASARKAN TINGKAT KESULITAN
-- Mudah: mengingat fakta langsung
-- Menengah: memahami hubungan dan urutan informasi
-- Sulit: menghubungkan beberapa informasi dan menarik kesimpulan
-- =========================================================

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Apa peran utama Padang sebelum berkembang menjadi pusat pemerintahan kolonial?', 'Padang telah menjadi kawasan permukiman dan perdagangan masyarakat pesisir sebelum kedatangan bangsa Eropa.', 1
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Pusat permukiman dan perdagangan masyarakat pesisir', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Ibu kota Provinsi Sumatera Barat', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Pusat industri modern', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Pusat pemerintahan Jepang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Pada tanggal berapa peristiwa perlawanan masyarakat Pauh dan Koto Tangah terhadap loji Belanda terjadi?', 'Peristiwa tersebut terjadi pada 7 Agustus 1669 dan kemudian menjadi dasar penetapan hari jadi Kota Padang.', 2
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '7 Agustus 1669', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '17 Agustus 1945', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '9 November 2005', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '19 Juli 1947', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Siapa tokoh yang menjabat sebagai Wali Kota Padang pada 1946–1947 dan gugur dalam perjuangan?', 'Bagindo Aziz Chan menjabat sebagai Wali Kota Padang pada 1946–1947 dan gugur pada 19 Juli 1947.', 3
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Bagindo Aziz Chan', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'François Thomas Le Même', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Marah Rusli', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Tidak disebutkan dalam materi', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Berapa jumlah pulau kecil yang tercatat dalam wilayah administratif Kota Padang menurut materi?', 'Materi menyebutkan bahwa wilayah administratif Kota Padang memiliki 19 pulau kecil.', 4
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '19 pulau kecil', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '21 pulau kecil', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '16 pulau kecil', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '68 pulau kecil', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Novel apa yang menjadi inspirasi nama Jembatan Siti Nurbaya?', 'Nama jembatan terinspirasi dari tokoh dalam novel Sitti Nurbaya karya Marah Rusli yang diterbitkan pada 1922.', 5
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Sitti Nurbaya', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Tenggelamnya Kapal Van der Wijck', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Salah Asuhan', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Layar Terkembang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Mudah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Mengapa kawasan Padang berkembang menjadi wilayah perdagangan yang strategis sejak masa awal?', 'Letaknya di pesisir barat menjadikan Padang penghubung antara masyarakat pedalaman Minangkabau dan perdagangan maritim.', 1
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Karena menjadi penghubung pedalaman Minangkabau dengan perdagangan maritim', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Karena sejak awal menjadi ibu kota Indonesia', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Karena seluruh wilayahnya berupa pegunungan', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Karena menjadi pusat perkebunan Belanda terbesar', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Urutan peristiwa pergantian kekuasaan Eropa di Padang yang sesuai materi adalah ...', 'Materi menjelaskan François Thomas Le Même menguasai Padang pada 1793, Inggris mengambil alih pada 1795, lalu Belanda kembali memperkuat pengaruh pada 1819.', 2
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Prancis pada 1793 → Inggris pada 1795 → Belanda kembali pada 1819', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Inggris pada 1793 → Belanda pada 1795 → Prancis pada 1819', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Belanda pada 1793 → Prancis pada 1795 → Inggris pada 1819', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Jepang pada 1793 → Inggris pada 1795 → Belanda pada 1819', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Apa perubahan penting pada kedudukan Padang pada tahun 1837?', 'Pada 1837, Padang menjadi pusat pemerintahan wilayah Pesisir Barat Sumatera atau Sumatra''s Westkust.', 3
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Menjadi pusat pemerintahan Sumatra''s Westkust', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Menjadi ibu kota de facto Sumatera Barat', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Menjadi wilayah pendudukan Jepang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Ditetapkan sebagai hari jadi kota', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Pernyataan manakah yang tepat mengenai sungai di Kota Padang berdasarkan materi?', 'Materi menyebutkan lima sungai besar dan 16 sungai kecil, sehingga totalnya 21 sungai.', 4
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Terdapat lima sungai besar dan 16 sungai kecil', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Terdapat 19 sungai besar dan dua sungai kecil', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Terdapat 21 sungai besar saja', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Terdapat 16 sungai besar dan lima pulau kecil', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Mengapa keberadaan Kampung Pondok dan Masjid Muhammadan dianggap sebagai jejak keberagaman budaya Padang?', 'Materi mengaitkan Kampung Pondok dengan komunitas Tionghoa dan Masjid Muhammadan dengan komunitas India Muslim.', 5
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Keduanya menjadi contoh jejak komunitas berbeda dalam sejarah kota', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Keduanya dibangun sebagai benteng VOC', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Keduanya merupakan pulau kecil di Padang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Keduanya menjadi pusat pemerintahan Jepang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Menengah'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Berdasarkan rangkaian informasi sejarah, kesimpulan paling tepat tentang faktor yang membuat Padang penting bagi kekuatan Eropa adalah ...', 'Materi berulang kali menghubungkan posisi Padang di pesisir barat dengan perdagangan, loji VOC, dan persaingan kekuasaan Eropa.', 1
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Letaknya strategis bagi perdagangan di pesisir barat Sumatera', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Padang memiliki wilayah daratan paling luas di Indonesia', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Padang merupakan pusat pertambangan emas terbesar', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Padang tidak memiliki hubungan dengan jalur maritim', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 1;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Apa hubungan antara peristiwa 7 Agustus 1669 dan identitas Kota Padang saat ini?', 'Perlawanan masyarakat Pauh dan Koto Tangah terhadap loji Belanda pada 7 Agustus 1669 kemudian dijadikan dasar penetapan hari jadi Kota Padang.', 2
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Peristiwa itu menjadi dasar penetapan hari jadi Kota Padang', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Peristiwa itu menandai Padang menjadi ibu kota provinsi', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Peristiwa itu mengakhiri pendudukan Jepang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Peristiwa itu menandai pembangunan Jembatan Siti Nurbaya', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 2;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Manakah pernyataan yang paling tepat untuk membedakan peran Padang pada 1667 dan 1837?', 'Pada 1667 VOC membangun loji sebagai pusat perdagangan dan pertahanan; pada 1837 Padang menjadi pusat pemerintahan Sumatra''s Westkust.', 3
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '1667: pusat perdagangan dan pertahanan VOC; 1837: pusat pemerintahan wilayah', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '1667: ibu kota provinsi; 1837: pusat pendudukan Jepang', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '1667: pusat sastra; 1837: pusat pariwisata', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, '1667: wilayah Inggris; 1837: wilayah Prancis', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 3;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Materi menyebut Padang memiliki garis pantai sekitar 68,126 km, 19 pulau kecil, dan 21 sungai. Kesimpulan geografis apa yang paling didukung oleh data tersebut?', 'Gabungan data pesisir, pulau, dan sungai menunjukkan bahwa kondisi geografis Padang beragam dan tidak hanya berupa kawasan perkotaan daratan.', 4
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Kondisi geografis Padang beragam, mencakup pesisir, pulau, dan sungai', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Seluruh wilayah Padang merupakan kawasan kepulauan', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Padang tidak memiliki kawasan pesisir', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Seluruh sungai Padang bermuara di satu pulau yang sama', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 4;

INSERT INTO pertanyaan_kuis (id_kuis, pertanyaan, penjelasan, urutan)
SELECT kuis.id_kuis, 'Mengapa gelar Pahlawan Nasional Bagindo Aziz Chan pada 2005 dapat disebut sebagai pengakuan yang datang jauh setelah perjuangannya?', 'Bagindo Aziz Chan gugur pada 19 Juli 1947, sedangkan gelar Pahlawan Nasional diberikan pada 9 November 2005.', 5
FROM kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit';

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Gelar diberikan puluhan tahun setelah beliau gugur pada 1947', 1
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Gelar diberikan sebelum beliau menjadi wali kota', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Beliau baru mulai berjuang pada 2005', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 5;

INSERT INTO pilihan_jawaban (id_pertanyaan, teks_pilihan, is_benar)
SELECT pertanyaan_kuis.id_pertanyaan, 'Materi menyebut beliau menerima gelar pada 1947', 0
FROM pertanyaan_kuis
JOIN kuis ON kuis.id_kuis = pertanyaan_kuis.id_kuis
JOIN tingkat_kesulitan ON tingkat_kesulitan.id_tingkat = kuis.id_tingkat
JOIN kota ON kota.id_kota = kuis.id_kota
WHERE kota.nama_kota = 'Kota Padang'
  AND tingkat_kesulitan.nama_tingkat = 'Sulit'
  AND pertanyaan_kuis.urutan = 5;

-- Data stempel Kota Padang
INSERT INTO stempel (
    id_kota,
    nama_stempel,
    deskripsi,
    skor_minimum
)
SELECT
    id_kota,
    'Penjelajah Kota Padang',
    'Stempel penghargaan bagi peserta yang berhasil menyelesaikan kuis Kota Padang.',
    80
FROM kota
WHERE nama_kota = 'Kota Padang';


-- =========================================================
-- BAGIAN 4: PEMERIKSAAN STRUKTUR DATABASE
-- =========================================================

SHOW TABLES;

