import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
	env: { PIN_EDITOR_PASSWORD: 'a-strong-test-password' }
}));

vi.mock('../../configurate/env.js', () => ({ env: mocks.env }));

const {
	authorizePinEditor,
	pinEditorPasswordRequired,
	requirePinEditor,
	verifyPinEditorPassword
} = await import('./pinEditor.js');

beforeEach(() => {
	mocks.env.PIN_EDITOR_PASSWORD = 'a-strong-test-password';
});

afterEach(() => {
	vi.unstubAllEnvs();
});

describe('pin editor authorization', () => {
	it('accepts only the configured password', () => {
		expect(() =>
			verifyPinEditorPassword('a-strong-test-password')
		).not.toThrow();
		expect(() => verifyPinEditorPassword('incorrect')).toThrow(
			expect.objectContaining({ status: 401 })
		);
	});

	it('requires the same-origin request and bearer password for edits', () => {
		const url = new URL('https://literasi.example/api/peta/pins');
		const request = new Request(url, {
			method: 'POST',
			headers: {
				origin: url.origin,
				authorization: 'Bearer a-strong-test-password'
			}
		});

		expect(() => requirePinEditor(request, url)).not.toThrow();
		expect(() => requirePinEditor(new Request(url), url)).toThrow(
			expect.objectContaining({ status: 403 })
		);
	});

	it('disables the editor when no server password is configured', () => {
		mocks.env.PIN_EDITOR_PASSWORD = '';
		expect(() => verifyPinEditorPassword('any-password')).toThrow(
			expect.objectContaining({ status: 503 })
		);
	});

	it('allows password-free editor access only from loopback during development', () => {
		vi.stubEnv('NODE_ENV', 'development');
		mocks.env.PIN_EDITOR_PASSWORD = '';
		const url = new URL('http://localhost:5173/api/peta/pins');
		const request = new Request(url, {
			method: 'POST',
			headers: { origin: url.origin }
		});

		expect(pinEditorPasswordRequired()).toBe(false);
		expect(() =>
			authorizePinEditor(request, url, '', '::1')
		).not.toThrow();
		expect(() => requirePinEditor(request, url, '::ffff:127.0.0.1')).not.toThrow();
		expect(() => requirePinEditor(request, url, '192.168.1.5')).toThrow(
			expect.objectContaining({ status: 403 })
		);
	});

	it('requires the password outside development even when none is configured', () => {
		vi.stubEnv('NODE_ENV', 'production');
		mocks.env.PIN_EDITOR_PASSWORD = '';

		expect(pinEditorPasswordRequired()).toBe(true);
		expect(() => verifyPinEditorPassword('any-password')).toThrow(
			expect.objectContaining({ status: 503 })
		);
	});
});
