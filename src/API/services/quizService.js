import { runMakeQuizPipeline } from '../../AI/pipelines/makeQuiz.js';
import { appConfig } from '../../configurate/app.js';
import { quizRepo } from '../../database/repositories/quiz.js';
import { regionsRepo } from '../../database/repositories/regions.js';
import { stampsRepo } from '../../database/repositories/stamps.js';
import { AppError } from '../errors.js';

export const quizService = {
	async createQuiz(visitorId, { regionSlug }) {
		const region = await regionsRepo.findBySlug(regionSlug);
		if (!region) throw new AppError('Daerah tidak ditemukan.', 404, 'NOT_FOUND');

		const quiz = await runMakeQuizPipeline({ regionName: region.name, regionSlug });
		const session = await quizRepo.createSession({
			id: crypto.randomUUID(),
			visitorId,
			regionSlug,
			questions: quiz.questions
		});
		return { sessionId: session.id, ...quiz };
	},
	async submitAnswers(visitorId, { sessionId, answers }) {
		const session = await quizRepo.findSession(sessionId);
		if (!session) throw new AppError('Sesi kuis tidak ditemukan.', 404, 'NOT_FOUND');
		const total = session.questions.length;
		const correct = session.questions.reduce((count, question) => {
			const answer = answers.find((item) => item.questionId === question.id);
			const expected = question.correctAnswer ?? question.answer;
			return count + (answer?.answer === expected ? 1 : 0);
		}, 0);
		const score = total === 0 ? 0 : Math.round((correct / total) * 100);
		const passed = score >= appConfig.quiz.passScore;
		const stamp =
			passed && session?.regionId
				? await stampsRepo.award(visitorId, session.regionId, score)
				: { awarded: false };
		return { score, passed, receivedCount: answers.length, stamp };
	}
};
