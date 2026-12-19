import { pool } from "../../configurate/database.js";

export const stampsRepo = {
  async findByVisitor(visitorId) {
    const [rows] = await pool.execute(
      `SELECT
         s.id,
         s.visitor_id,
         s.kota_id,
         s.sumber,
         s.diraih_pada,
         k.kode,
         k.nama
       FROM stempel s
       JOIN kota k ON k.id = s.kota_id
       WHERE s.visitor_id = ?
       ORDER BY s.diraih_pada DESC`,
      [visitorId],
    );

    return rows.map((row) => ({
      id: row.id,
      visitorId: row.visitor_id,
      regionId: row.kota_id,
      regionSlug:
        row.nama === "Kota Solok"
          ? "kota-solok"
          : row.kode.replaceAll("_", "-"),
      regionName: row.nama,
      source: row.sumber,
      earnedAt: row.diraih_pada,
    }));
  },

  async award(visitorId, regionId, score) {
    const [result] = await pool.execute(
      `INSERT INTO stempel (visitor_id, kota_id, sumber)
       VALUES (?, ?, 'kuis')
       ON DUPLICATE KEY UPDATE
         id = LAST_INSERT_ID(id)`,
      [visitorId, regionId],
    );

    const [rows] = await pool.execute(
      `SELECT
         id,
         visitor_id,
         kota_id,
         sumber,
         diraih_pada
       FROM stempel
       WHERE id = ?
       LIMIT 1`,
      [result.insertId],
    );

    const stamp = rows[0];

    return {
      awarded: Boolean(stamp),
      stamp: stamp
        ? {
            id: stamp.id,
            visitorId: stamp.visitor_id,
            regionId: stamp.kota_id,
            source: stamp.sumber,
            score,
            earnedAt: stamp.diraih_pada,
          }
        : null,
    };
  },
};
