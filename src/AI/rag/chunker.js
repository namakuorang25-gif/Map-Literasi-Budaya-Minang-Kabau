/**
 * Potong teks korpus menjadi potongan kecil yang tumpang tindih (chunking).
 */
export function chunkText(text, { chunkSize = 800, overlap = 120 } = {}) {
	const cleaned = (text ?? '').trim();
	if (!cleaned) return [];
	const chunks = [];
	const step = Math.max(1, chunkSize - overlap);
	for (let i = 0; i < cleaned.length; i += step) {
		chunks.push(cleaned.slice(i, i + chunkSize));
	}
	return chunks;
}
