import { store } from './store.js';

export const aiCacheRepo = {
	async get(key) {
		return store.aiCache.get(key) ?? null;
	},
	async set(key, value) {
		store.aiCache.set(key, value);
		return value;
	}
};
