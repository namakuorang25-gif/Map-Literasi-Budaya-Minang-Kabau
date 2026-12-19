import { aiConfig } from '../configurate/ai.js';

export const UNKNOWN_FALLBACK =
	'Maaf, saya belum menemukan sumber terpercaya di korpus untuk menjawab pertanyaan itu.';

/**
 * Pastikan jawaban hanya menggunakan sumber di atas threshold korpus.
 */
export function hasSufficientContext(chunks, threshold = aiConfig.corpusThreshold) {
	if (!Array.isArray(chunks) || chunks.length === 0) return false;
	return chunks.some((c) => (c.score ?? 1) >= threshold);
}

/**
 * Validasi bahwa setiap sitasi merujuk ke chunk yang benar-benar diambil.
 */
export function filterValidCitations(citations, chunks) {
	const allowed = new Set(chunks.map((c) => c.id));
	return (citations ?? []).filter((cite) => allowed.has(cite.id));
}
