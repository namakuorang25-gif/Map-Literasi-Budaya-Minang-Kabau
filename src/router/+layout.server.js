import { regionService } from '../API/services/regionService.js';

export async function load({ locals }) {
	const regions = await regionService.listRegions();
	return {
		visitorId: locals.visitorId,
		regions
	};
}
