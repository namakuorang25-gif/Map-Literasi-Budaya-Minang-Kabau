import { env } from './env.js';

export const databaseConfig = {
	connectionString: env.DATABASE_URL,
	maxPoolSize: 10,
	idleTimeoutMillis: 30_000
};
