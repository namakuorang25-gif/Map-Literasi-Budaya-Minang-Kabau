import { regionService } from '../../API/services/regionService.js';

export async function load() {
	const regions = await regionService.listRegions();
	return { regions };
}
