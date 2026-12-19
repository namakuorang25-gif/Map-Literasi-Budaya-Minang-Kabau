import { readdir, readFile } from 'node:fs/promises';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createMysqlPool } from '../src/database/mysql.server.js';

const schemaDirectory = join(dirname(fileURLToPath(import.meta.url)), '../src/database/schema');

async function main() {
	const pool = createMysqlPool();
	try {
		await pool.query(
			`CREATE TABLE IF NOT EXISTS schema_migrations (
				name VARCHAR(255) PRIMARY KEY,
				applied_at DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
			) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4`
		);

		const files = (await readdir(schemaDirectory))
			.filter((file) => file.endsWith('.sql'))
			.sort();

		for (const file of files) {
			const [rows] = await pool.execute(
				'SELECT 1 FROM schema_migrations WHERE name = ?',
				[file]
			);
			if (rows.length) continue;

			const sql = await readFile(join(schemaDirectory, file), 'utf8');
			const connection = await pool.getConnection();
			try {
				await connection.query(sql);
				await connection.execute('INSERT INTO schema_migrations (name) VALUES (?)', [
					file
				]);
				console.log(`[migrate] Applied ${file}`);
			} finally {
				connection.release();
			}
		}
	} finally {
		await pool.end();
	}
}

main().catch((err) => {
	console.error('[migrate] Gagal:', err.message);
	process.exitCode = 1;
});
