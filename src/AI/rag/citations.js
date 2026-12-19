export function formatCitations(chunks = []) {
	return chunks.map((chunk, idx) => ({
		index: idx + 1,
		id: chunk.id,
		title: chunk.title,
		sourceUrl: chunk.source_url ?? chunk.sourceUrl ?? null
	}));
}
