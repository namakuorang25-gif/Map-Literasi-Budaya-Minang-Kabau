import { store } from './store.js';

export const visitorsRepo = {
	async upsert(visitorId) {
		store.visitors.set(visitorId, {
			id: visitorId,
			lastSeenAt: new Date().toISOString()
		});
		return store.visitors.get(visitorId);
	}
};
