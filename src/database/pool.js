import { databaseConfig } from '../configurate/database.js';

/**
 * Pool koneksi PostgreSQL (server-only).
 * TODO: Install `pg` lalu ganti stub ini dengan `new pg.Pool(databaseConfig)`.
 */
export const pool = {
	config: databaseConfig,
	async query(_sql, _params = []) {
		throw new Error('Database pool belum dihubungkan. Install `pg` dan lengkapi src/database/pool.js.');
	}
};
