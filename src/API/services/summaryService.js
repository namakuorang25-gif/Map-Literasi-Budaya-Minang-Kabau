import { runSummarizePipeline } from "../../AI/pipelines/summarize.js";
import { aiCacheRepo } from "../../database/repositories/aiCache.js";
import { regionsRepo } from "../../database/repositories/regions.js";
import { AppError } from "../errors.js";

export const summaryService = {
  async getSummary({ regionSlug, mode }) {
    const region = await regionsRepo.findBySlug(regionSlug);
    if (!region)
      throw new AppError("Daerah tidak ditemukan.", 404, "NOT_FOUND");

    const cacheKey = `summary:${regionSlug}:${mode}`;
    const cached = await aiCacheRepo.get(cacheKey);
    if (cached) return cached;

    const result = await runSummarizePipeline({
      regionName: region.name,
      regionSlug,
      mode,
    });
    await aiCacheRepo.set(cacheKey, result);
    return result;
  },
};
