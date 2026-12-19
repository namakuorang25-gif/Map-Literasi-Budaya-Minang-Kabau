import { handleGetFakta } from '../../../API/handlers/faktaHandler.js';

export function GET() {
	return handleGetFakta();
}
