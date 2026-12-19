import { aiClient } from '../client.js';
import { hasSufficientContext, UNKNOWN_FALLBACK } from '../guards.js';
import { buildTanyaPrompt } from '../prompts/tanya.js';
import { formatCitations } from '../rag/citations.js';
import { retrieveChunks } from '../rag/retriever.js';

export async function* runAnswerPipeline({ question, regionSlug }) {
	const chunks = await retrieveChunks(question, { regionSlug });
	if (!hasSufficientContext(chunks)) {
		yield { type: 'token', data: UNKNOWN_FALLBACK };
		yield { type: 'sources', data: [] };
		return;
	}

	const context = chunks.map((c) => c.content).join('\n---\n');
	const prompt = buildTanyaPrompt({ question, context });

	for await (const token of aiClient.stream(prompt)) {
		yield { type: 'token', data: token };
	}
	yield { type: 'sources', data: formatCitations(chunks) };
}
