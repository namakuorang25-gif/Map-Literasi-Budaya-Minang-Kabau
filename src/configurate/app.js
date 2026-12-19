import { env } from './env.js';

export const appConfig = {
	name: 'Literasi Minang',
	visitorCookieName: 'lm_visitor_id',
	rateLimit: {
		max: env.RATE_LIMIT_MAX,
		windowMs: env.RATE_LIMIT_WINDOW_MS
	},
	quiz: {
		questionCount: env.QUIZ_QUESTION_COUNT,
		passScore: env.QUIZ_PASS_SCORE
	}
};
