export const stampsRepo = {
	async findByVisitor(_visitorId) {
		// TODO: Ambil stempel dari tabel `stamps`
		return [];
	},
	async award(_visitorId, _regionId, _score) {
		return { awarded: false };
	}
};
