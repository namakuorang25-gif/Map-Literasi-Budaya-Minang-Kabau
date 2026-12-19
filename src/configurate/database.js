import mysql from "mysql2/promise";
import { env } from "./env.js";

if (!env.DATABASE_URL) {
  throw new Error("DATABASE_URL belum diatur di file .env");
}

if (new URL(env.DATABASE_URL).protocol !== "mysql:") {
  throw new Error("DATABASE_URL harus menggunakan protokol mysql://.");
}

export const databaseConfig = {
  connectionString: env.DATABASE_URL,
  maxPoolSize: 10,
  idleTimeoutMillis: 30000,
};

export const pool = mysql.createPool(env.DATABASE_URL);
