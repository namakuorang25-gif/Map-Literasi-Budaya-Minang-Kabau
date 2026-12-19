import { corpusRepo } from '../../database/repositories/corpus.js';

export async function retrieveChunks(query, options = {}) {
	return corpusRepo.findRelevant(query, options);
}
