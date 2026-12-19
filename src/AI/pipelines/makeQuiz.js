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
	const questions = Array.from({ length: Math.max(1, questionCount) }, (_, index) => ({
		id: `${regionSlug}-${index + 1}`,
		prompt: `Pertanyaan ${index + 1}: Manakah ciri budaya yang terkait dengan ${regionName}?`,
		options: [
			'A. Rumah gadang dan adat matrilineal',
			'B. Rumah panggung Toraja',
			'C. Candi Borobudur',
			'D. Wayang kulit Bali'
		],
		answer: 'A',
		correctAnswer: 'A',
		explanation: 'Rumah gadang dan adat matrilineal merupakan ciri budaya Minangkabau.'
	}));
	return { regionSlug, questionCount, raw: res.text, questions };
}
