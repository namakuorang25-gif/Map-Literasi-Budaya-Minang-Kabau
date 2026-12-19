/**
 * Pembaca & validator env (dijalankan sekali saat boot di server).
 * PERINGATAN: Jangan pernah mengimpor file ini dari komponen browser/client!
 * Rekomendasi SvelteKit: pindahkan ke `src/lib/server/` atau beri suffix `.server.js`
 * agar SvelteKit otomatis memblokir import dari client.
 */
function readInt(name, fallback) {
	const raw = process.env[name];
	if (raw === undefined || raw === '') return fallback;
	const parsed = Number.parseInt(raw, 10);
	return Number.isFinite(parsed) ? parsed : fallback;
}

function readFloat(name, fallback) {
	const raw = process.env[name];
	if (raw === undefined || raw === '') return fallback;
	const parsed = Number.parseFloat(raw);
	return Number.isFinite(parsed) ? parsed : fallback;
}

export const env = {
	DATABASE_URL: process.env.DATABASE_URL ?? '',
	PIN_EDITOR_PASSWORD: process.env.PIN_EDITOR_PASSWORD ?? '',
	AI_PROVIDER: process.env.AI_PROVIDER ?? 'gemini',
	AI_MODEL: process.env.AI_MODEL ?? 'gemini-2.5-flash',
	AI_API_KEY: process.env.AI_API_KEY ?? '',
	AI_MAX_TOKENS: readInt('AI_MAX_TOKENS', 1024),
	AI_CORPUS_THRESHOLD: readFloat('AI_CORPUS_THRESHOLD', 0.72),
	RATE_LIMIT_MAX: readInt('RATE_LIMIT_MAX', 60),
	RATE_LIMIT_WINDOW_MS: readInt('RATE_LIMIT_WINDOW_MS', 60_000),
	QUIZ_QUESTION_COUNT: readInt('QUIZ_QUESTION_COUNT', 5),
	QUIZ_PASS_SCORE: readInt('QUIZ_PASS_SCORE', 80)
};
