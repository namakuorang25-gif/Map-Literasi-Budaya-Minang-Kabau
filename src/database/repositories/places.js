import { pool } from "../../configurate/database.js";
import { regionsRepo } from "./regions.js";

const categories = [
  { slug: "wisata", name: "Wisata" },
  { slug: "budaya", name: "Budaya" },
  { slug: "kuliner", name: "Kuliner" },
];

const databaseCategories = {
  wisata: { category: "wisata", name: "Wisata" },
  budaya: { category: "budaya", name: "Budaya" },
  kuliner: { category: "makanan", name: "Kuliner" },
};

const specialPlaces = [
  {
    id: 1001,
    regionSlug: "bukittinggi",
    slug: "jam-gadang",
    name: "Jam Gadang",
    categorySlug: "wisata",
    categoryName: "Wisata",
    latitude: -0.3052036,
    longitude: 100.3695462,
    coordinateSource: "https://www.openstreetmap.org/way/1375076612",
  },
  {
    id: 1002,
    regionSlug: "tanah-datar",
    slug: "istano-basa-pagaruyung",
    name: "Istano Basa Pagaruyung",
    categorySlug: "budaya",
    categoryName: "Budaya",
    summary:
      "Replika istana Kerajaan Pagaruyung dengan arsitektur Rumah Gadang bertingkat.",
    description:
      "Replika istana Kerajaan Pagaruyung dengan arsitektur Rumah Gadang bertingkat.",
    latitude: -0.4713638,
    longitude: 100.6214909,
    coordinateSource: "https://www.openstreetmap.org/way/1365675212",
  },
];

function slugify(value) {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

async function getPlaces({ regionSlug, categorySlug, query } = {}) {
  const region = regionSlug ? await regionsRepo.findBySlug(regionSlug) : null;
  if (regionSlug && !region) return [];

  const databaseCategory = categorySlug
    ? databaseCategories[categorySlug]
    : null;
  if (categorySlug && !databaseCategory) return [];

  const conditions = ["c.kategori IN ('wisata', 'budaya', 'makanan')"];
  const parameters = [];

  if (region) {
    conditions.push("c.kota_id = ?");
    parameters.push(region.id);
  }

  if (databaseCategory) {
    conditions.push("c.kategori = ?");
    parameters.push(databaseCategory.category);
  }

  const normalizedQuery = query?.trim();
  if (normalizedQuery) {
    conditions.push("(COALESCE(c.judul, '') LIKE ? OR c.isi LIKE ?)");
    parameters.push(`%${normalizedQuery}%`, `%${normalizedQuery}%`);
  }

  const [rows] = await pool.execute(
    `SELECT
       c.id,
       c.kategori,
       c.urutan,
       c.judul,
       c.isi,
       REPLACE(k.kode, '_', '-') AS region_slug
     FROM konten c
     JOIN kota k ON k.id = c.kota_id
     WHERE ${conditions.join(" AND ")}
     ORDER BY k.id, c.kategori, c.urutan`,
    parameters,
  );

  const places = rows.map((row) => {
    const categorySlug = row.kategori === "makanan" ? "kuliner" : row.kategori;
    const categoryName = databaseCategories[categorySlug].name;
    const name = row.judul || `${categoryName} ${row.urutan}`;
    const slug = slugify(row.judul || `${categorySlug}-${row.urutan}`);
    const place = {
      id: row.id,
      regionSlug: row.region_slug,
      slug,
      name,
      categorySlug,
      categoryName,
      summary: row.isi,
      description: row.isi,
    };
    const specialPlace = specialPlaces.find(
      (item) => item.regionSlug === place.regionSlug && item.slug === slug,
    );

    return specialPlace
      ? {
          ...specialPlace,
          ...place,
          latitude: specialPlace.latitude,
          longitude: specialPlace.longitude,
          coordinateSource: specialPlace.coordinateSource,
        }
      : place;
  });

  const matchingSpecialPlaces = specialPlaces.filter((place) => {
    if (regionSlug && place.regionSlug !== regionSlug) return false;
    if (categorySlug && place.categorySlug !== categorySlug) return false;
    if (!normalizedQuery) return true;

    return `${place.name} ${place.summary ?? ""} ${place.description ?? ""}`
      .toLowerCase()
      .includes(normalizedQuery.toLowerCase());
  });

  const existingPlaces = new Set(
    places.map((place) => `${place.regionSlug}:${place.slug}`),
  );

  return [
    ...places,
    ...matchingSpecialPlaces.filter(
      (place) => !existingPlaces.has(`${place.regionSlug}:${place.slug}`),
    ),
  ];
}

export const placesRepo = {
  async findByRegionSlug(regionSlug, categorySlug = null) {
    return getPlaces({ regionSlug, categorySlug });
  },

  async findBySlug(regionSlug, placeSlug) {
    const places = await getPlaces({ regionSlug });
    return places.find((place) => place.slug === placeSlug) ?? null;
  },

  async search(query) {
    if (!query.trim()) return [];
    return getPlaces({ query });
  },

  async findCategories() {
    return categories.map((category) => ({ ...category }));
  },
};
