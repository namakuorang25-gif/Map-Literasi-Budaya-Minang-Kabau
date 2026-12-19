import { appConfig } from '../../configurate/app.js';
import { aiClient } from '../client.js';
import { buildKuisPrompt } from '../prompts/kuis.js';
import { retrieveChunks } from '../rag/retriever.js';

export async function runMakeQuizPipeline({ regionName, regionSlug }) {
	const questionCount = appConfig.quiz.questionCount;
	const chunks = await retrieveChunks(regionName, { regionSlug });
	const context = chunks.map((c) => c.content).join('\n---\n');
	const prompt = buildKuisPrompt({ regionName, questionCount, context });
	const res = await aiClient.generate(prompt);
	return { regionSlug, questionCount, raw: res.text, questions: [] };
}
