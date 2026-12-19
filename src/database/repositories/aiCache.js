export const aiCacheRepo = {
	async get(_cacheKey) {
		// TODO: Ambil dari tabel `ai_cache` selama `expires_at > NOW()`
		return null;
	},
	async set(_cacheKey, _payload, _ttlSeconds = 3600) {
		return undefined;
	}
};
