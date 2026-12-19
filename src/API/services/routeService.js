import { runPlanRoutePipeline } from "../../AI/pipelines/planRoute.js";
import { routesRepo } from "../../database/repositories/routes.js";

export const routeService = {
  async planRoute(visitorId, preferences) {
    const result = await runPlanRoutePipeline({ preferences });
    const saved = await routesRepo.save({
      id: crypto.randomUUID(),
      visitorId,
      preferences,
      stops: result.stops,
    });
    return { ...result, routeId: saved.id };
  },
};
