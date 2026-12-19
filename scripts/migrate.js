/**
 * Script migrasi database dari `src/database/schema/*.sql`.
 * Jalankan dengan: `npm run db:migrate`
 *
 * Penting: `docker-entrypoint-initdb.d` hanya berjalan sekali saat volume DB baru dibuat,
 * jadi gunakan script ini sebagai sumber kebenaran migrasi skema.
 */
async function main() {
	console.log('[migrate] Skeleton siap — jalankan file SQL di src/database/schema/ secara berurutan.');
}

main().catch((err) => {
	console.error('[migrate] Gagal:', err);
	process.exitCode = 1;
});
