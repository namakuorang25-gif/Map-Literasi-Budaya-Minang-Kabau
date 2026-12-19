import { beforeEach, describe, expect, it, vi } from 'vitest';

const mocks = vi.hoisted(() => ({
	env: { PIN_EDITOR_PASSWORD: 'a-strong-test-password' }
}));

vi.mock('../../configurate/env.js', () => ({ env: mocks.env }));

const { requirePinEditor, verifyPinEditorPassword } = await import('./pinEditor.js');

beforeEach(() => {
	mocks.env.PIN_EDITOR_PASSWORD = 'a-strong-test-password';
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
});
