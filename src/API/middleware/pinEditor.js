import { createHash, timingSafeEqual } from 'node:crypto';
import { AppError } from '../errors.js';
import { env } from '../../configurate/env.js';

function passwordMatches(candidate) {
	const candidateHash = createHash('sha256').update(candidate).digest();
	const configuredHash = createHash('sha256')
		.update(env.PIN_EDITOR_PASSWORD)
		.digest();
	return timingSafeEqual(candidateHash, configuredHash);
}

export function verifyPinEditorPassword(password) {
	if (!env.PIN_EDITOR_PASSWORD) {
		throw new AppError(
			'Editor pin belum diaktifkan. Atur PIN_EDITOR_PASSWORD pada server.',
			503,
			'PIN_EDITOR_NOT_CONFIGURED'
		);
	}

	if (
		typeof password !== 'string' ||
		password.length > 512 ||
		!passwordMatches(password)
	) {
		throw new AppError('Kata sandi editor tidak sesuai.', 401, 'UNAUTHORIZED');
	}
}

export function requirePinEditor(request, url) {
	if (request.headers.get('origin') !== url.origin) {
		throw new AppError('Permintaan editor tidak diizinkan.', 403, 'FORBIDDEN');
	}

	const authorization = request.headers.get('authorization') ?? '';
	if (!authorization.startsWith('Bearer ')) {
		throw new AppError('Akses editor diperlukan.', 401, 'UNAUTHORIZED');
	}

	verifyPinEditorPassword(authorization.slice('Bearer '.length));
}
