import { regionService } from '../../API/services/regionService.js';
import { pinEditorPasswordRequired } from '../../API/middleware/pinEditor.js';

export async function load() {
	const regions = await regionService.listRegions();
	return { regions, pinEditorPasswordRequired: pinEditorPasswordRequired() };
}
