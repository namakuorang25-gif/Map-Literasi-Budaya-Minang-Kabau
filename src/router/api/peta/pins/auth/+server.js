import { AppError, errorResponse } from '../../../../../API/errors.js';
import { verifyPinEditorPassword } from '../../../../../API/middleware/pinEditor.js';

export async function POST({ request, url }) {
	try {
		if (request.headers.get('origin') !== url.origin) {
			throw new AppError('Permintaan editor tidak diizinkan.', 403, 'FORBIDDEN');
		}

		let body;
		try {
			body = await request.json();
		} catch (error) {
			if (error instanceof SyntaxError) {
				throw new AppError('Isi permintaan tidak valid.', 400, 'BAD_REQUEST');
			}
			throw error;
		}

		verifyPinEditorPassword(body?.password);
		return Response.json({ authorized: true });
	} catch (error) {
		return errorResponse(error);
	}
}
