import { AppError } from '../API/errors.js';
import { databaseConfig } from '../configurate/database.js';
import { createPool } from 'mysql2/promise';

let pool;

function getConnectionOptions() {
	if (!databaseConfig.connectionString) {
		throw new AppError(
			'Database belum dikonfigurasi. Isi DATABASE_URL MySQL pada lingkungan server.',
			503,
			'DATABASE_NOT_CONFIGURED'
		);
	}

	let url;
	try {
		url = new URL(databaseConfig.connectionString);
	} catch {
		throw new AppError(
			'DATABASE_URL tidak valid. Gunakan format mysql://user:password@host:3306/database.',
			503,
			'DATABASE_URL_INVALID'
		);
	}

	if (url.protocol !== 'mysql:') {
		throw new AppError(
			'DATABASE_URL harus menggunakan protokol mysql://.',
			503,
			'DATABASE_URL_INVALID'
		);
	}

	let user;
	let password;
	let database;
	try {
		user = decodeURIComponent(url.username);
		password = decodeURIComponent(url.password);
		database = decodeURIComponent(url.pathname.slice(1));
	} catch {
		throw new AppError(
			'DATABASE_URL memuat user, kata sandi, atau nama database yang tidak valid.',
			503,
			'DATABASE_URL_INVALID'
		);
	}

	if (!url.hostname || !user || !database) {
		throw new AppError(
			'DATABASE_URL MySQL harus memuat user, host, dan nama database.',
			503,
			'DATABASE_URL_INVALID'
		);
	}

	return {
		host: url.hostname,
		port: Number(url.port || 3306),
		user,
		password,
		database,
		waitForConnections: true,
		connectionLimit: databaseConfig.maxPoolSize,
		idleTimeout: databaseConfig.idleTimeoutMillis,
		timezone: 'Z'
	};
}

export function createMysqlPool() {
	return createPool(getConnectionOptions());
}

export function getMysqlPool() {
	pool ??= createMysqlPool();
	return pool;
}
