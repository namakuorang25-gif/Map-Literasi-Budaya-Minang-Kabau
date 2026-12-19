import { placesRepo } from "../../database/repositories/places.js";
import { regionsRepo } from "../../database/repositories/regions.js";

export const regionService = {
  async listRegions() {
    return regionsRepo.findAll();
  },
  async getRegionDetail(slug, categorySlug = null) {
    const region = await regionsRepo.findBySlug(slug);
    if (!region) return null;
    const places = await placesRepo.findByRegionSlug(slug, categorySlug);
    return { region, places };
  },
  async getPlaceDetail(regionSlug, placeSlug) {
    const region = await regionsRepo.findBySlug(regionSlug);
    if (!region) return null;
    const place = await placesRepo.findBySlug(regionSlug, placeSlug);
    if (!place) return null;
    return { region, place };
  },
  async search(query) {
    const q = query.trim().toLowerCase();
    const [allRegions, places] = await Promise.all([
      regionsRepo.findAll(),
      placesRepo.search(q),
    ]);
    const regions = q
      ? allRegions.filter(
          (r) => r.name.toLowerCase().includes(q) || r.slug.includes(q),
        )
      : [];
    return { regions, places };
  },
};
