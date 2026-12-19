import { handleRingkasan } from '../../../../API/handlers/aiHandler.js';

export function POST({ request }) {
	return handleRingkasan(request);
}
