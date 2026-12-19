import { describe, expect, it, vi } from 'vitest';
import { AppError, errorResponse } from './errors.js';

describe('errorResponse', () => {
	it('preserves application error status and message', async () => {
		const response = errorResponse(new AppError('Database belum dikonfigurasi.', 503, 'DATABASE_NOT_CONFIGURED'));

		expect(response.status).toBe(503);
		expect(await response.json()).toEqual({
			error: { code: 'DATABASE_NOT_CONFIGURED', message: 'Database belum dikonfigurasi.' }
		});
	});

	it('reports MySQL connection failures with an actionable response', async () => {
		const log = vi.spyOn(console, 'error').mockImplementation(() => {});
		try {
			const error = Object.assign(new Error('connect ECONNREFUSED'), {
				code: 'ECONNREFUSED'
			});
			const response = errorResponse(error);

			expect(response.status).toBe(503);
			expect(await response.json()).toEqual({
				error: {
					code: 'DATABASE_UNAVAILABLE',
					message:
						'MySQL tidak dapat diakses. Pastikan server MySQL aktif dan DATABASE_URL benar.'
				}
			});
			expect(log).toHaveBeenCalledWith('[API Database Error]', error);
		} finally {
			log.mockRestore();
		}
	});
});
