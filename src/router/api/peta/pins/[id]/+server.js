import { errorResponse } from '../../../../../API/errors.js';
import { requirePinEditor } from '../../../../../API/middleware/pinEditor.js';
import { mapPinService } from '../../../../../API/services/mapPinService.js';
import { AppError } from '../../../../../API/errors.js';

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

export async function PUT({ request, url, params, getClientAddress }) {
	try {
		requirePinEditor(request, url, getClientAddress());
		const pin = await mapPinService.update(params.id, await readJson(request));
		return Response.json({ pin });
	} catch (error) {
		return errorResponse(error);
	}
}

export async function DELETE({ request, url, params, getClientAddress }) {
	try {
		requirePinEditor(request, url, getClientAddress());
		await mapPinService.delete(params.id);
		return new Response(null, { status: 204 });
	} catch (error) {
		return errorResponse(error);
	}
}
