import { stampsRepo } from "../../database/repositories/stamps.js";

export const passportService = {
  async getPassport(visitorId) {
    const stamps = await stampsRepo.findByVisitor(visitorId);
    return { visitorId, stamps };
  },
};
