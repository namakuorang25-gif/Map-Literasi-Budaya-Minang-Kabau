import { pool } from "../../configurate/database.js";

export const corpusRepo = {
  async findRelevant(query, options = {}) {
    const normalizedQuery = query.trim();
    if (!normalizedQuery) return [];

    const regionFilter = options.regionSlug
      ? "AND REPLACE(k.kode, '_', '-') = ?"
      : "";
    const parameters = [normalizedQuery, normalizedQuery];
    if (options.regionSlug) parameters.push(options.regionSlug);

    const [rows] = await pool.execute(
      `SELECT
         c.id,
         CONCAT_WS('\\n', NULLIF(c.judul, ''), c.isi) AS content,
         MATCH(c.judul, c.isi)
           AGAINST (? IN NATURAL LANGUAGE MODE) AS relevance
       FROM konten c
       JOIN kota k ON k.id = c.kota_id
       WHERE MATCH(c.judul, c.isi)
           AGAINST (? IN NATURAL LANGUAGE MODE) > 0
         ${regionFilter}
       ORDER BY relevance DESC
       LIMIT 8`,
      parameters,
    );

    const maxRelevance = Math.max(...rows.map((row) => row.relevance), 0);

    return rows.map((row) => ({
      id: row.id,
      content: row.content,
      score: maxRelevance > 0 ? row.relevance / maxRelevance : 0,
    }));
  },
};
