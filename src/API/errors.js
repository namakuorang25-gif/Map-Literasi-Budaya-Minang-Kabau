export class AppError extends Error {
  constructor(message, status = 500, code = "INTERNAL_ERROR") {
    super(message);
    this.name = "AppError";
    this.status = status;
    this.code = code;
  }
}

const MYSQL_CONNECTION_ERROR_CODES = new Set([
	'ECONNREFUSED',
	'ECONNRESET',
	'ETIMEDOUT',
	'EHOSTUNREACH',
	'ENETUNREACH',
	'ENOTFOUND',
	'PROTOCOL_CONNECTION_LOST',
	'ER_ACCESS_DENIED_ERROR',
	'ER_BAD_DB_ERROR'
]);

export function errorResponse(err) {
	if (err instanceof AppError) {
		return Response.json(
			{ error: { code: err.code, message: err.message } },
			{ status: err.status }
		);
	}
	if (MYSQL_CONNECTION_ERROR_CODES.has(err?.code)) {
		console.error('[API Database Error]', err);
		return Response.json(
			{
				error: {
					code: 'DATABASE_UNAVAILABLE',
					message:
						'MySQL tidak dapat diakses. Pastikan server MySQL aktif dan DATABASE_URL benar.'
				}
			},
			{ status: 503 }
		);
	}
	console.error('[API Error]', err);
	return Response.json(
		{ error: { code: 'INTERNAL_ERROR', message: 'Terjadi kesalahan pada server.' } },
		{ status: 500 }
	);
}
