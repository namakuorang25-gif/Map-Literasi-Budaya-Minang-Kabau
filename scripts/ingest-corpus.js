/**
 * Script ingest korpus → tabel `corpus_chunks` + `fun_facts`.
 * Jalankan dengan: `npm run db:ingest`
 *
 * TODO: Hubungkan ke driver PostgreSQL (mis. `pg`), chunker (`src/AI/rag/chunker.js`),
 * dan embedding provider yang dipilih.
 */
async function main() {
	console.log('[ingest-corpus] Skeleton siap — implementasikan pembacaan korpus & insert ke DB.');
}

main().catch((err) => {
	console.error('[ingest-corpus] Gagal:', err);
	process.exitCode = 1;
});
