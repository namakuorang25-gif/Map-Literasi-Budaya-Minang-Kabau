import { errorResponse } from '../../../../API/errors.js';
import { requirePinEditor } from '../../../../API/middleware/pinEditor.js';
import { mapPinService } from '../../../../API/services/mapPinService.js';
import { AppError } from '../../../../API/errors.js';

async function readJson(request) {
	try {
		return await request.json();
	} catch (error) {
		if (error instanceof SyntaxError) {
			throw new AppError('Isi permintaan tidak valid.', 400, 'BAD_REQUEST');
		}
		throw error;
	}
}

export async function GET() {
	try {
		return Response.json({ pins: await mapPinService.list() });
	} catch (error) {
		return errorResponse(error);
	}
}

export async function POST({ request, url, getClientAddress }) {
	try {
		requirePinEditor(request, url, getClientAddress());
		const pin = await mapPinService.create(await readJson(request));
		return Response.json({ pin }, { status: 201 });
	} catch (error) {
		return errorResponse(error);
	}
}
