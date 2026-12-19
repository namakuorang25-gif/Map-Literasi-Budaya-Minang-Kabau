-- query_contoh.sql | contoh pemakaian setelah semua data masuk
USE sumbar_kota;

-- 1) Jumlah baris per tabel
SELECT 'kota' t, COUNT(*) n FROM kota UNION ALL SELECT 'kota_profil', COUNT(*) FROM kota_profil
UNION ALL SELECT 'julukan', COUNT(*) FROM julukan UNION ALL SELECT 'konten', COUNT(*) FROM konten
UNION ALL SELECT 'sumber', COUNT(*) FROM sumber UNION ALL SELECT 'soal', COUNT(*) FROM soal
UNION ALL SELECT 'opsi_jawaban', COUNT(*) FROM opsi_jawaban;

-- 2) Semua sejarah Padang, berurutan
SELECT urutan, isi FROM konten
WHERE kota_id = (SELECT id FROM kota WHERE kode = 'padang') AND kategori = 'sejarah'
ORDER BY urutan;

-- 3) Daftar wisata Bukittinggi (judul + keterangan)
SELECT judul, isi FROM konten
WHERE kota_id = (SELECT id FROM kota WHERE kode = 'bukittinggi') AND kategori = 'wisata'
ORDER BY urutan;

-- 4) Cari kata di seluruh materi (FULLTEXT)
SELECT k.nama, c.kategori, c.isi
FROM konten c JOIN kota k ON k.id = c.kota_id
WHERE MATCH(c.judul, c.isi) AGAINST ('randang' IN NATURAL LANGUAGE MODE);

-- 5) Soal Level 4 (Sangat Susah) beserta pilihannya
SELECT kota, nomor, pertanyaan, opsi_a, opsi_b, opsi_c, opsi_d, jawaban_benar
FROM v_soal_lengkap WHERE kesulitan = 'Sangat Susah';

-- 6) Jumlah soal per kota per tingkat kesulitan
SELECT k.nama, lk.nama AS kesulitan, COUNT(*) AS jumlah
FROM soal s JOIN kota k ON k.id = s.kota_id JOIN level_kesulitan lk ON lk.level = s.level
GROUP BY k.nama, lk.level, lk.nama ORDER BY k.nama, lk.level;

-- 7) Contoh menyimpan hasil peserta: Budi menjawab 3 soal Kota Padang (kota_id = 7)
INSERT INTO percobaan_kuis (peserta, kota_id) VALUES ('Budi', 7);
SET @pid = LAST_INSERT_ID();
INSERT INTO jawaban_peserta (percobaan_id, soal_id, huruf_dipilih) VALUES
  (@pid, 701, 'A'), (@pid, 702, 'B'), (@pid, 703, NULL);
SELECT * FROM v_hasil_kuis WHERE percobaan_id = @pid;
