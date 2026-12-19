import { regionsSeed } from '../seeds/regions.js';

export const regionsRepo = {
	async findAll() {
		// TODO: Ganti dengan query PostgreSQL dari `pool.js`
		return regionsSeed;
	},
	async findBySlug(slug) {
		return regionsSeed.find((r) => r.slug === slug) ?? null;
	}
};
