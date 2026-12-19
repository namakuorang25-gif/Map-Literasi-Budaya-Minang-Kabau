import { pool } from "../../configurate/database.js";

function mapRegion(row) {
  return {
    id: row.id,
    slug: row.kode.replaceAll("_", "-"),
    name: row.nama,
    capital: null,
    description: row.tagline,
  };
}

export const regionsRepo = {
  async findAll() {
    const [rows] = await pool.execute(
      "SELECT id, kode, nama, tagline FROM kota ORDER BY id",
    );

    return rows.map(mapRegion);
  },

  async findBySlug(slug) {
    const [rows] = await pool.execute(
      `SELECT id, kode, nama, tagline
       FROM kota
       WHERE REPLACE(kode, '_', '-') = ?
       LIMIT 1`,
      [slug],
    );

    return rows.length ? mapRegion(rows[0]) : null;
  },
};
