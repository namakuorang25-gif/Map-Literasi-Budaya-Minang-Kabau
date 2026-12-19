import { passportService } from '../../API/services/passportService.js';

export async function load({ locals }) {
	const passport = await passportService.getPassport(locals.visitorId);
	return { passport };
}
