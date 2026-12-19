export const corpusRepo = {
	async findRelevant(query, options = {}) {
		const subject = options.regionSlug ? options.regionSlug.replaceAll('-', ' ') : query;
		return [
			{
				id: 'local-corpus',
				content: `Budaya Minangkabau di ${subject} mencakup adat, rumah gadang, kuliner, seni pertunjukan, dan kearifan lokal.`
			}
		];
	}
};
