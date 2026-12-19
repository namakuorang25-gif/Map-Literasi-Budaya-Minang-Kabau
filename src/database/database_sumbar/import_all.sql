-- import_all.sql | jalankan SEMUA file berurutan (klien mysql / mariadb)
-- Cara: buka terminal DI FOLDER INI, lalu:
--     mysql -u root -p < import_all.sql
-- (perintah SOURCE hanya bekerja di klien mysql CLI, bukan di semua ekstensi VS Code)

SOURCE 00_schema.sql;
SOURCE 01_referensi.sql;
SOURCE padang_panjang.sql;
SOURCE bukittinggi.sql;
SOURCE solok.sql;
SOURCE pariaman.sql;
SOURCE payakumbuh.sql;
SOURCE sawahlunto.sql;
SOURCE padang.sql;
