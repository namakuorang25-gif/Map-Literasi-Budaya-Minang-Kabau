import { handleTanya } from '../../../../API/handlers/aiHandler.js';

export function POST({ request }) {
	return handleTanya(request);
}
