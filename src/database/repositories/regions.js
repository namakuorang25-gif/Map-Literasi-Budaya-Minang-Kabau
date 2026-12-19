import { pool } from "../../configurate/database.js";

const regionCatalog = [
  ["agam", "Kabupaten Agam", "Lubuk Basung"],
  ["dharmasraya", "Kabupaten Dharmasraya", "Pulau Punjung"],
  ["kepulauan-mentawai", "Kabupaten Kepulauan Mentawai", "Tuapejat"],
  ["lima-puluh-kota", "Kabupaten Lima Puluh Kota", "Sarilamak"],
  ["padang-pariaman", "Kabupaten Padang Pariaman", "Parit Malintang"],
  ["pasaman", "Kabupaten Pasaman", "Lubuk Sikaping"],
  ["pasaman-barat", "Kabupaten Pasaman Barat", "Simpang Empat"],
  ["pesisir-selatan", "Kabupaten Pesisir Selatan", "Painan"],
  ["sijunjung", "Kabupaten Sijunjung", "Muaro Sijunjung"],
  ["solok", "Kabupaten Solok", "Arosuka"],
  ["solok-selatan", "Kabupaten Solok Selatan", "Padang Aro"],
  ["tanah-datar", "Kabupaten Tanah Datar", "Batusangkar"],
  ["padang", "Kota Padang", "Padang"],
  ["kota-solok", "Kota Solok", "Solok"],
  ["sawahlunto", "Kota Sawahlunto", "Sawahlunto"],
  ["padang-panjang", "Kota Padang Panjang", "Padang Panjang"],
  ["bukittinggi", "Kota Bukittinggi", "Bukittinggi"],
  ["payakumbuh", "Kota Payakumbuh", "Payakumbuh"],
  ["pariaman", "Kota Pariaman", "Pariaman"],
];

const databaseBackedSlugs = new Set([
  "padang",
  "bukittinggi",
  "padang-panjang",
  "pariaman",
  "payakumbuh",
  "sawahlunto",
  "kota-solok",
]);

function mapRegion(row) {
  const slug =
    row.nama === "Kota Solok" ? "kota-solok" : row.kode.replaceAll("_", "-");
  const region = regionCatalog.find(([catalogSlug]) => catalogSlug === slug);

  return {
    id: row.id,
    slug,
    name: row.nama,
    capital: region?.[2] ?? null,
    description: row.tagline,
    quizAvailable: Boolean(row.quiz_available),
  };
}

function mapCatalogRegion([slug, name, capital]) {
  return {
    id: null,
    slug,
    name,
    capital,
    description: null,
    quizAvailable: false,
  };
}

function mergeDatabaseRegions(rows) {
  const databaseRegions = new Map(rows.map((row) => {
    const region = mapRegion(row);
    return [region.slug, region];
  }));

  return regionCatalog.map(
    (definition) =>
      databaseRegions.get(definition[0]) ?? mapCatalogRegion(definition),
  );
}

export const regionsRepo = {
  async findAll() {
    const [rows] = await pool.execute(
      `SELECT
         kota.id,
         kota.kode,
         kota.nama,
         kota.tagline,
         EXISTS (
           SELECT 1 FROM soal WHERE soal.kota_id = kota.id
         ) AS quiz_available
       FROM kota
       ORDER BY kota.id`,
    );

    return mergeDatabaseRegions(rows);
  },

  async findBySlug(slug) {
    const definition = regionCatalog.find(
      ([catalogSlug]) => catalogSlug === slug,
    );
    if (!definition) return null;

    if (!databaseBackedSlugs.has(slug)) {
      return mapCatalogRegion(definition);
    }

    const databaseSlug = slug === "kota-solok" ? "solok" : slug;
    const [rows] = await pool.execute(
      `SELECT
         kota.id,
         kota.kode,
         kota.nama,
         kota.tagline,
         EXISTS (
           SELECT 1 FROM soal WHERE soal.kota_id = kota.id
         ) AS quiz_available
       FROM kota
       WHERE REPLACE(kota.kode, '_', '-') = ?
       LIMIT 1`,
      [databaseSlug],
    );

    return rows.length ? mapRegion(rows[0]) : mapCatalogRegion(definition);
  },
};
