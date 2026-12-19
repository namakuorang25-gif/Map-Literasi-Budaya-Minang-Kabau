import { handleBuatKuis } from '../../../../API/handlers/kuisHandler.js';

export function POST({ request, locals }) {
	return handleBuatKuis(request, locals);
}
