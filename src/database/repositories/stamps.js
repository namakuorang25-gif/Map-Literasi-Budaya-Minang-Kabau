import { store } from './store.js';
import { regions } from './regions.js';

export const stampsRepo = {
	async findByVisitor(visitorId) {
		return (store.stamps.get(visitorId) ?? []).map((stamp) => ({ ...stamp }));
	},
	async award(visitorId, regionId, score) {
		const stamps = store.stamps.get(visitorId) ?? [];
		const existing = stamps.find((stamp) => stamp.regionId === regionId);
		const region = regions.find((item) => item.id === regionId);
		if (existing) {
			existing.score = Math.max(existing.score, score);
			existing.regionSlug = region?.slug ?? existing.regionSlug;
		} else {
			stamps.push({
				regionId,
				regionSlug: region?.slug ?? '',
				score,
				earnedAt: new Date().toISOString()
			});
		}
		store.stamps.set(visitorId, stamps);
		return { awarded: true, stamp: { ...(existing ?? stamps.at(-1)) } };
	}
};
