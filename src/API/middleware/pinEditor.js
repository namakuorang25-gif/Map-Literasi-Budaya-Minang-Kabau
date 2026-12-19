import { createHash, timingSafeEqual } from 'node:crypto';
import { AppError } from '../errors.js';
import { env } from '../../configurate/env.js';

export function pinEditorPasswordRequired() {
	return process.env.NODE_ENV !== 'development' || Boolean(env.PIN_EDITOR_PASSWORD);
}

function isLoopbackAddress(address) {
	return ['127.0.0.1', '::1', '::ffff:127.0.0.1'].includes(address);
}

function requireSameOrigin(request, url) {
	if (request.headers.get('origin') !== url.origin) {
		throw new AppError('Permintaan editor tidak diizinkan.', 403, 'FORBIDDEN');
	}
}

function requireLocalDevelopmentAccess(clientAddress) {
	if (pinEditorPasswordRequired()) return false;
	if (!isLoopbackAddress(clientAddress)) {
		throw new AppError(
			'Editor tanpa sandi hanya dapat digunakan dari komputer lokal.',
			403,
			'FORBIDDEN'
		);
	}
	return true;
}

function passwordMatches(candidate) {
	const candidateHash = createHash('sha256').update(candidate).digest();
	const configuredHash = createHash('sha256')
		.update(env.PIN_EDITOR_PASSWORD)
		.digest();
	return timingSafeEqual(candidateHash, configuredHash);
}

export function verifyPinEditorPassword(password) {
	if (!pinEditorPasswordRequired()) return;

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

export function authorizePinEditor(request, url, password, clientAddress) {
	requireSameOrigin(request, url);
	if (requireLocalDevelopmentAccess(clientAddress)) return;
	verifyPinEditorPassword(password);
}

export function requirePinEditor(request, url, clientAddress) {
	requireSameOrigin(request, url);
	if (requireLocalDevelopmentAccess(clientAddress)) return;

	const authorization = request.headers.get('authorization') ?? '';
	if (!authorization.startsWith('Bearer ')) {
		throw new AppError('Akses editor diperlukan.', 401, 'UNAUTHORIZED');
	}

	verifyPinEditorPassword(authorization.slice('Bearer '.length));
}
