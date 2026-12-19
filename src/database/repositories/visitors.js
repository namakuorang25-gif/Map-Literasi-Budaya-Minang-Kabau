export const visitorsRepo = {
	async upsert(_visitorId) {
		// TODO: Insert/update `visitors.last_seen`
		return { id: _visitorId };
	}
};
