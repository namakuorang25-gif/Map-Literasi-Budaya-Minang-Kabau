import { store } from './store.js';

export const routesRepo = {
	async save(route) {
		store.routes.set(route.id, { ...route });
		return { ...route };
	}
};
