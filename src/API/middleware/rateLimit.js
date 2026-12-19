import { appConfig } from "../../configurate/app.js";
import { AppError } from "../errors.js";

/**
 * Rate limiter in-memory sederhana.
 * Catatan produksi: tidak dibagi antar container / hilang saat restart;
 * pertimbangkan Redis atau PostgreSQL jika dijalankan multi-instance.
 */
const buckets = new Map();

export function checkRateLimit(key) {
  const now = Date.now();
  const { max, windowMs } = appConfig.rateLimit;
  const entry = buckets.get(key);

  if (!entry || now > entry.resetAt) {
    buckets.set(key, { count: 1, resetAt: now + windowMs });
    return;
  }

  entry.count += 1;
  if (entry.count > max) {
    throw new AppError(
      "Terlalu banyak permintaan. Coba lagi sebentar.",
      429,
      "RATE_LIMITED",
    );
  }
}
