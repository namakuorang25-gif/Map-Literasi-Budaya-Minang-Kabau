-- =====================================================================
-- 00_schema.sql  |  Database: sumbar_kota
-- Skema untuk materi 7 kota di Sumatera Barat + kuis
-- Target: MySQL 8 / MariaDB 10.5+ (utf8mb4)
-- Jalankan file ini PERTAMA, lalu 01_referensi.sql, lalu file per kota.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS sumbar_kota
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sumbar_kota;

SET FOREIGN_KEY_CHECKS = 0;
DROP VIEW  IF EXISTS v_hasil_kuis;
DROP VIEW  IF EXISTS v_soal_lengkap;
DROP TABLE IF EXISTS rute_titik;
DROP TABLE IF EXISTS rute;
DROP TABLE IF EXISTS stempel;
DROP TABLE IF EXISTS jawaban_peserta;
DROP TABLE IF EXISTS percobaan_kuis;
DROP TABLE IF EXISTS opsi_jawaban;
DROP TABLE IF EXISTS soal;
DROP TABLE IF EXISTS sumber;
DROP TABLE IF EXISTS konten;
DROP TABLE IF EXISTS julukan;
DROP TABLE IF EXISTS kota_profil;
DROP TABLE IF EXISTS kota;
DROP TABLE IF EXISTS level_pengetahuan;
DROP TABLE IF EXISTS level_kesulitan;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------- tabel referensi ----------
CREATE TABLE level_kesulitan (
  level  TINYINT      NOT NULL PRIMARY KEY,
  nama   VARCHAR(30)  NOT NULL
) ENGINE=InnoDB;

CREATE TABLE level_pengetahuan (
  level      TINYINT      NOT NULL PRIMARY KEY,
  gelar      VARCHAR(50)  NOT NULL,
  makna      VARCHAR(150) NOT NULL,
  nilai_min  TINYINT UNSIGNED NOT NULL,
  nilai_max  TINYINT UNSIGNED NOT NULL
) ENGINE=InnoDB;

-- ---------- data kota ----------
CREATE TABLE kota (
  id       TINYINT UNSIGNED NOT NULL PRIMARY KEY,
  kode     VARCHAR(30)  NOT NULL UNIQUE,   -- mis. 'padang_panjang'
  nama     VARCHAR(60)  NOT NULL,          -- mis. 'Kota Padang Panjang'
  tagline  VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

-- profil singkat: satu baris per atribut (Pembentukan, Wilayah, Letak, ...)
CREATE TABLE kota_profil (
  id       INT UNSIGNED NOT NULL PRIMARY KEY,
  kota_id  TINYINT UNSIGNED NOT NULL,
  urutan   TINYINT UNSIGNED NOT NULL,
  label    VARCHAR(60)  NOT NULL,
  nilai    VARCHAR(400) NOT NULL,
  FOREIGN KEY (kota_id) REFERENCES kota(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- julukan: satu baris per julukan
CREATE TABLE julukan (
  id       INT UNSIGNED NOT NULL PRIMARY KEY,
  kota_id  TINYINT UNSIGNED NOT NULL,
  teks     VARCHAR(200) NOT NULL,
  FOREIGN KEY (kota_id) REFERENCES kota(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- isi materi: satu baris per paragraf / butir
CREATE TABLE konten (
  id        INT UNSIGNED NOT NULL PRIMARY KEY,
  kota_id   TINYINT UNSIGNED NOT NULL,
  kategori  ENUM('sejarah','budaya','wisata','makanan','fakta') NOT NULL,
  urutan    SMALLINT UNSIGNED NOT NULL,
  judul     VARCHAR(150) NULL,             -- nama objek (wisata/makanan), bila ada
  isi       TEXT NOT NULL,
  FOREIGN KEY (kota_id) REFERENCES kota(id) ON DELETE CASCADE,
  INDEX idx_konten_kota_kategori (kota_id, kategori, urutan),
  FULLTEXT KEY ft_konten (judul, isi)
) ENGINE=InnoDB;

CREATE TABLE sumber (
  id       INT UNSIGNED NOT NULL PRIMARY KEY,
  kota_id  TINYINT UNSIGNED NOT NULL,
  teks     VARCHAR(500) NOT NULL,
  FOREIGN KEY (kota_id) REFERENCES kota(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------- kuis ----------
CREATE TABLE soal (
  id             INT UNSIGNED NOT NULL PRIMARY KEY,
  kota_id        TINYINT UNSIGNED NOT NULL,
  nomor          TINYINT UNSIGNED NOT NULL,      -- nomor urut di dokumen (1-10)
  level          TINYINT NOT NULL,               -- tingkat kesulitan 1-4
  pertanyaan     VARCHAR(500) NOT NULL,
  jawaban_benar  CHAR(1) NOT NULL,               -- A/B/C/D
  pembahasan     VARCHAR(600) NOT NULL,
  FOREIGN KEY (kota_id) REFERENCES kota(id) ON DELETE CASCADE,
  FOREIGN KEY (level)   REFERENCES level_kesulitan(level),
  UNIQUE KEY uq_soal_kota_nomor (kota_id, nomor),
  CHECK (jawaban_benar IN ('A','B','C','D'))
) ENGINE=InnoDB;

CREATE TABLE opsi_jawaban (
  id        INT UNSIGNED NOT NULL PRIMARY KEY,
  soal_id   INT UNSIGNED NOT NULL,
  huruf     CHAR(1) NOT NULL,
  teks      VARCHAR(300) NOT NULL,
  FOREIGN KEY (soal_id) REFERENCES soal(id) ON DELETE CASCADE,
  UNIQUE KEY uq_opsi (soal_id, huruf),
  CHECK (huruf IN ('A','B','C','D'))
) ENGINE=InnoDB;

-- ---------- (opsional) menyimpan hasil peserta kuis ----------
CREATE TABLE percobaan_kuis (
  id        INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  peserta   VARCHAR(80) NOT NULL,
  kota_id   TINYINT UNSIGNED NULL,               -- NULL = kuis gabungan 70 soal
  waktu     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (kota_id) REFERENCES kota(id)
) ENGINE=InnoDB;

CREATE TABLE jawaban_peserta (
  percobaan_id  INT UNSIGNED NOT NULL,
  soal_id       INT UNSIGNED NOT NULL,
  huruf_dipilih CHAR(1) NULL,                    -- NULL = tidak dijawab
  PRIMARY KEY (percobaan_id, soal_id),
  FOREIGN KEY (percobaan_id) REFERENCES percobaan_kuis(id) ON DELETE CASCADE,
  FOREIGN KEY (soal_id)      REFERENCES soal(id)
) ENGINE=InnoDB;

-- ---------- view ----------
-- Soal + 4 opsi dalam satu baris (untuk ditampilkan / dicek cepat)
CREATE VIEW v_soal_lengkap AS
SELECT s.id AS soal_id, k.nama AS kota, s.nomor, lk.nama AS kesulitan, s.pertanyaan,
       MAX(CASE WHEN o.huruf='A' THEN o.teks END) AS opsi_a,
       MAX(CASE WHEN o.huruf='B' THEN o.teks END) AS opsi_b,
       MAX(CASE WHEN o.huruf='C' THEN o.teks END) AS opsi_c,
       MAX(CASE WHEN o.huruf='D' THEN o.teks END) AS opsi_d,
       s.jawaban_benar, s.pembahasan
FROM soal s
JOIN kota k ON k.id = s.kota_id
JOIN level_kesulitan lk ON lk.level = s.level
JOIN opsi_jawaban o ON o.soal_id = s.id
GROUP BY s.id, k.nama, s.nomor, lk.nama, s.pertanyaan, s.jawaban_benar, s.pembahasan;

-- Hasil kuis: Nilai = benar / total * 100, lalu dipetakan ke level pengetahuan
CREATE VIEW v_hasil_kuis AS
SELECT h.*,
       (SELECT lp.level FROM level_pengetahuan lp
         WHERE h.nilai >= lp.nilai_min
         ORDER BY lp.nilai_min DESC LIMIT 1) AS level_pengetahuan
FROM (
  SELECT p.id AS percobaan_id, p.peserta, p.waktu,
         COALESCE(k.nama, 'Kuis gabungan (7 kota)') AS cakupan,
         COUNT(*) AS total_soal,
         COALESCE(SUM(jp.huruf_dipilih = s.jawaban_benar), 0) AS jawaban_benar,
         ROUND(COALESCE(SUM(jp.huruf_dipilih = s.jawaban_benar), 0) / COUNT(*) * 100, 2) AS nilai
  FROM percobaan_kuis p
  JOIN jawaban_peserta jp ON jp.percobaan_id = p.id
  JOIN soal s ON s.id = jp.soal_id
  LEFT JOIN kota k ON k.id = p.kota_id
  GROUP BY p.id, p.peserta, p.waktu, k.nama
) h;

CREATE TABLE stempel (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  visitor_id  CHAR(36) NOT NULL,
  kota_id     TINYINT UNSIGNED NOT NULL,
  sumber      VARCHAR(30) NOT NULL,            -- mis. 'kuis'
  percobaan_id INT UNSIGNED NULL,
  diraih_pada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_stempel (visitor_id, kota_id),  -- award() idempoten
  FOREIGN KEY (kota_id) REFERENCES kota(id),
  FOREIGN KEY (percobaan_id) REFERENCES percobaan_kuis(id) ON DELETE SET NULL
);

CREATE TABLE rute (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  visitor_id  CHAR(36) NOT NULL,
  judul       VARCHAR(120) NULL,
  dibuat_pada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_rute_visitor (visitor_id)
);

CREATE TABLE rute_titik (
  rute_id  INT UNSIGNED NOT NULL,
  urutan   TINYINT UNSIGNED NOT NULL,
  kota_id  TINYINT UNSIGNED NOT NULL,
  konten_id INT UNSIGNED NULL,                  -- objek wisata, bila ada
  PRIMARY KEY (rute_id, urutan),
  FOREIGN KEY (rute_id) REFERENCES rute(id) ON DELETE CASCADE,
  FOREIGN KEY (kota_id) REFERENCES kota(id),
  FOREIGN KEY (konten_id) REFERENCES konten(id) ON DELETE SET NULL
);
