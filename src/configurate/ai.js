import { env } from './env.js';

export const aiConfig = {
	provider: env.AI_PROVIDER,
	model: env.AI_MODEL,
	apiKey: env.AI_API_KEY,
	maxTokens: env.AI_MAX_TOKENS,
	corpusThreshold: env.AI_CORPUS_THRESHOLD
};
