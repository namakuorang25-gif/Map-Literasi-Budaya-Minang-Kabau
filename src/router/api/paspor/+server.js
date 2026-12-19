import { handleGetPaspor } from '../../../API/handlers/pasporHandler.js';

export function GET({ locals }) {
	return handleGetPaspor(locals);
}
