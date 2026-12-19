import { errorResponse } from './API/errors.js';
import { checkRateLimit } from './API/middleware/rateLimit.js';
import { ensureVisitor } from './API/middleware/visitor.js';

export async function handle({ event, resolve }) {
	event.locals.visitorId = await ensureVisitor(event.cookies);

	if (event.url.pathname.startsWith('/api/')) {
		try {
			const clientKey = `${event.locals.visitorId}:${event.url.pathname}`;
			checkRateLimit(clientKey);
		} catch (err) {
			return errorResponse(err);
		}
	}

	return resolve(event);
}
