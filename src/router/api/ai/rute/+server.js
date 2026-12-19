import { handleRute } from '../../../../API/handlers/aiHandler.js';

export function POST({ request, locals }) {
	return handleRute(request, locals);
}
