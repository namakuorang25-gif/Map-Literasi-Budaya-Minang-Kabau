export const corpusRepo = {
	async findRelevant(_query, _options = {}) {
		// TODO: Query kemiripan vektor (pgvector) dari tabel `corpus_chunks`
		return [];
	},
	async insertChunks(_chunks) {
		return 0;
	}
};
