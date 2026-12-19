import { handleSearch } from '../../../API/handlers/cariHandler.js';

export function GET({ url }) {
	return handleSearch(url);
}
