-- 01_referensi.sql | data referensi (jalankan setelah 00_schema.sql)
USE sumbar_kota;

INSERT INTO level_kesulitan (level, nama) VALUES
  (1, 'Mudah'),
  (2, 'Menengah'),
  (3, 'Susah'),
  (4, 'Sangat Susah');

INSERT INTO level_pengetahuan (level, gelar, makna, nilai_min, nilai_max) VALUES
  (1, 'Penjelajah Pemula',       'Mengenali informasi dasar sebuah kota.',          0,  59),
  (2, 'Penjelajah Muda',         'Memahami sejarah dan karakteristik daerah.',      60, 74),
  (3, 'Penjelajah Ahli',         'Memahami berbagai aspek kehidupan daerah.',       75, 89),
  (4, 'Penjaga Warisan Budaya',  'Menguasai pengetahuan tentang kota tersebut.',    90, 100);
