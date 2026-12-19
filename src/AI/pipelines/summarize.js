import { aiClient } from '../client.js';
import { hasSufficientContext, UNKNOWN_FALLBACK } from '../guards.js';
import { buildRingkasanPrompt } from '../prompts/ringkasan.js';
import { formatCitations } from '../rag/citations.js';
import { retrieveChunks } from '../rag/retriever.js';

export async function runSummarizePipeline({ regionName, regionSlug, mode }) {
	const chunks = await retrieveChunks(regionName, { regionSlug });
	if (!hasSufficientContext(chunks)) {
		return { summary: UNKNOWN_FALLBACK, sources: [], mode };
	}

	const context = chunks.map((c) => c.content).join('\n---\n');
	const prompt = buildRingkasanPrompt({ regionName, mode, context });
	const res = await aiClient.generate(prompt);
	return { summary: res.text, sources: formatCitations(chunks), mode };
}
