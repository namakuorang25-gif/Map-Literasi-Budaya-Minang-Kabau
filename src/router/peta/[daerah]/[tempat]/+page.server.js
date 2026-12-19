import { error } from '@sveltejs/kit';
import { regionService } from '../../../../API/services/regionService.js';

export async function load({ params }) {
	const detail = await regionService.getPlaceDetail(params.daerah, params.tempat);
	if (!detail) {
		error(404, 'Tempat tidak ditemukan.');
	}
	return detail;
}
