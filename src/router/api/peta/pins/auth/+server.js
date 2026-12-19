import { AppError, errorResponse } from '../../../../../API/errors.js';
import { authorizePinEditor } from '../../../../../API/middleware/pinEditor.js';

export async function POST({ request, url, getClientAddress }) {
	try {
		let body;
		try {
			body = await request.json();
		} catch (error) {
			if (error instanceof SyntaxError) {
				throw new AppError('Isi permintaan tidak valid.', 400, 'BAD_REQUEST');
			}
			throw error;
		}

		authorizePinEditor(request, url, body?.password, getClientAddress());
		return Response.json({ authorized: true });
	} catch (error) {
		return errorResponse(error);
	}
}
