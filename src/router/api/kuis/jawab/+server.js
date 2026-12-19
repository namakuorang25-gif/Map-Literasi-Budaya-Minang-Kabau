import { handleJawabKuis } from '../../../../API/handlers/kuisHandler.js';

export function POST({ request, locals }) {
	return handleJawabKuis(request, locals);
}
