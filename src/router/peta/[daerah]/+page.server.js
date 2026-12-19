import { error } from '@sveltejs/kit';
import { regionService } from '../../../API/services/regionService.js';
import { pinEditorPasswordRequired } from '../../../API/middleware/pinEditor.js';

export async function load({ params, url }) {
	const category = url.searchParams.get('kategori');
	const detail = await regionService.getRegionDetail(params.daerah);
	if (!detail) {
		error(404, 'Daerah tidak ditemukan.');
	}
	return {
		...detail,
		activeCategory: category,
		pinEditorPasswordRequired: pinEditorPasswordRequired()
	};
}
