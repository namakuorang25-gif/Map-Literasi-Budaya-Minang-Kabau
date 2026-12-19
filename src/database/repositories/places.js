import { placesSeed } from '../seeds/places.js';

export const placesRepo = {
	async findByRegionSlug(regionSlug, categorySlug = null) {
		return placesSeed.filter(
			(p) => p.regionSlug === regionSlug && (!categorySlug || p.categorySlug === categorySlug)
		);
	},
	async findBySlug(regionSlug, placeSlug) {
		return placesSeed.find((p) => p.regionSlug === regionSlug && p.slug === placeSlug) ?? null;
	},
	async search(query) {
		const q = query.trim().toLowerCase();
		if (!q) return [];
		return placesSeed.filter((p) => p.name.toLowerCase().includes(q));
	}
};
