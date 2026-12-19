import { store } from './store.js';
import { regions } from './regions.js';

export const quizRepo = {
	async createSession(session) {
		const region = regions.find((item) => item.slug === session.regionSlug);
		const value = { ...session, regionId: region?.id ?? null };
		store.quizSessions.set(session.id, value);
		return { ...value };
	},
	async findSession(sessionId) {
		const session = store.quizSessions.get(sessionId);
		return session ? { ...session, questions: session.questions.map((q) => ({ ...q })) } : null;
	}
};
