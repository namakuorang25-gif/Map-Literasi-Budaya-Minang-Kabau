import { pool } from "../../configurate/database.js";
import { regionsRepo } from "./regions.js";

const categories = [
  { slug: "wisata", name: "Wisata" },
  { slug: "budaya", name: "Budaya" },
  { slug: "kuliner", name: "Kuliner" },
  { slug: "masjid", name: "Masjid" },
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
  {
    id: 1003,
    regionSlug: "padang",
    slug: "masjid-raya-sumatera-barat",
    name: "Masjid Raya Sumatera Barat",
    categorySlug: "masjid",
    categoryName: "Masjid",
    summary:
      "Masjid Raya Sumatera Barat merupakan salah satu landmark arsitektur dan keagamaan di Kota Padang.",
    description:
      "Masjid Raya Sumatera Barat merupakan salah satu landmark arsitektur dan keagamaan di Kota Padang.",
    latitude: -0.9243048,
    longitude: 100.3625392,
    coordinateSource: "https://www.openstreetmap.org/way/186897719",
  },
  {
    id: 1004,
    regionSlug: "padang",
    slug: "pantai-air-manis",
    name: "Pantai Air Manis",
    categorySlug: "wisata",
    categoryName: "Wisata",
    summary:
      "Pantai di kawasan Air Manis, Padang, yang dikenal dengan legenda Malin Kundang.",
    description:
      "Pantai di kawasan Air Manis, Padang, yang dikenal dengan legenda Malin Kundang.",
    latitude: -0.983452,
    longitude: 100.3595404,
    coordinateSource: "https://www.openstreetmap.org/way/166905156",
  },
  {
    id: 1005,
    regionSlug: "padang",
    slug: "museum-adityawarman",
    name: "Museum Adityawarman",
    categorySlug: "budaya",
    categoryName: "Budaya",
    summary:
      "Museum di Kota Padang yang menyimpan koleksi sejarah dan budaya Sumatera Barat.",
    description:
      "Museum di Kota Padang yang menyimpan koleksi sejarah dan budaya Sumatera Barat.",
    latitude: -0.9550166,
    longitude: 100.3558681,
    coordinateSource: "https://www.openstreetmap.org/way/1144612201",
  },
  {
    id: 1006,
    regionSlug: "padang",
    slug: "masjid-al-hakim",
    name: "Masjid Al-Hakim",
    categorySlug: "masjid",
    categoryName: "Masjid",
    summary: "Masjid Al-Hakim berada di kawasan Jalan Samudra, Kota Padang.",
    description: "Masjid Al-Hakim berada di kawasan Jalan Samudra, Kota Padang.",
    latitude: -0.9605174,
    longitude: 100.353209,
    coordinateSource: "https://www.openstreetmap.org/way/1145027523",
  },
  {
    id: 1007,
    regionSlug: "padang",
    slug: "masjid-taqwa-muhammadiyah",
    name: "Masjid Taqwa Muhammadiyah",
    categorySlug: "masjid",
    categoryName: "Masjid",
    summary: "Masjid Taqwa Muhammadiyah berada di Jalan M. Yamin, Kota Padang.",
    description: "Masjid Taqwa Muhammadiyah berada di Jalan M. Yamin, Kota Padang.",
    latitude: -0.9518528,
    longitude: 100.3598155,
    coordinateSource: "https://www.openstreetmap.org/way/1094450871",
  },
  {
    id: 1008,
    regionSlug: "padang",
    slug: "masjid-muhammadan",
    name: "Masjid Muhammadan",
    categorySlug: "masjid",
    categoryName: "Masjid",
    summary: "Masjid bersejarah yang berada di kawasan Pasa Gadang, Kota Padang.",
    description:
      "Masjid bersejarah yang berada di kawasan Pasa Gadang, Kota Padang.",
    latitude: -0.9614922,
    longitude: 100.3641455,
    coordinateSource: "https://www.openstreetmap.org/way/156351685",
  },
  {
    id: 1009,
    regionSlug: "padang",
    slug: "jembatan-siti-nurbaya",
    name: "Jembatan Siti Nurbaya",
    categorySlug: "wisata",
    categoryName: "Wisata",
    summary:
      "Jembatan di kawasan Batang Arau yang menjadi salah satu landmark Kota Padang.",
    description:
      "Jembatan di kawasan Batang Arau yang menjadi salah satu landmark Kota Padang.",
    latitude: -0.9651829,
    longitude: 100.3589399,
    coordinateSource: "https://www.openstreetmap.org/way/1145026003",
  },
  {
    id: 1010,
    regionSlug: "lima-puluh-kota",
    slug: "cagar-alam-lembah-harau",
    name: "Cagar Alam Lembah Harau",
    categorySlug: "wisata",
    categoryName: "Wisata",
    summary: "Kawasan alam Lembah Harau yang berada di Kabupaten Lima Puluh Kota.",
    description:
      "Kawasan alam Lembah Harau yang berada di Kabupaten Lima Puluh Kota.",
    latitude: -0.1006493,
    longitude: 100.6637256,
    coordinateSource: "https://www.openstreetmap.org/way/1124694174",
  },
  {
    id: 1011,
    regionSlug: "lima-puluh-kota",
    slug: "taman-wisata-alam-lembah-harau",
    name: "Taman Wisata Alam Lembah Harau",
    categorySlug: "wisata",
    categoryName: "Wisata",
    summary: "Kawasan wisata alam di Lembah Harau, Kabupaten Lima Puluh Kota.",
    description: "Kawasan wisata alam di Lembah Harau, Kabupaten Lima Puluh Kota.",
    latitude: -0.0717667,
    longitude: 100.700954,
    coordinateSource: "https://www.openstreetmap.org/way/1066421396",
  },
  {
    id: 1012,
    regionSlug: "lima-puluh-kota",
    slug: "kelok-9",
    name: "Kelok 9",
    categorySlug: "wisata",
    categoryName: "Wisata",
    summary:
      "Jalur berkelok dan kawasan pandang Kelok 9 di Kabupaten Lima Puluh Kota.",
    description:
      "Jalur berkelok dan kawasan pandang Kelok 9 di Kabupaten Lima Puluh Kota.",
    latitude: -0.0681393,
    longitude: 100.6978493,
    coordinateSource: "https://www.openstreetmap.org/node/595359842",
  },
  {
    id: 1013,
    regionSlug: "lima-puluh-kota",
    slug: "surau-taram",
    name: "Surau Taram",
    categorySlug: "masjid",
    categoryName: "Surau",
    summary:
      "Surau bersejarah di Jorong Cubadak, Nagari Taram, Kecamatan Harau.",
    description:
      "Surau bersejarah di Jorong Cubadak, Nagari Taram, Kecamatan Harau.",
    latitude: -0.210791,
    longitude: 100.696955,
    coordinateSource: "https://id.wikipedia.org/wiki/Surau_Taram",
    coordinateSourceLabel: "Wikipedia",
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

  if (categorySlug && !categories.some(({ slug }) => slug === categorySlug)) {
    return [];
  }

  const normalizedQuery = query?.trim();
  const databaseCategory = databaseCategories[categorySlug];
  const places =
    categorySlug === "masjid" || region?.id === null
      ? []
      : await getDatabasePlaces({
          region,
          databaseCategory,
          normalizedQuery,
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

async function getDatabasePlaces({ region, databaseCategory, normalizedQuery }) {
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
       CASE
         WHEN k.nama = 'Kota Solok' THEN 'kota-solok'
         ELSE REPLACE(k.kode, '_', '-')
       END AS region_slug
     FROM konten c
     JOIN kota k ON k.id = c.kota_id
     WHERE ${conditions.join(" AND ")}
     ORDER BY k.id, c.kategori, c.urutan`,
    parameters,
  );

  return rows.map((row) => {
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
          categorySlug: specialPlace.categorySlug,
          categoryName: specialPlace.categoryName,
          latitude: specialPlace.latitude,
          longitude: specialPlace.longitude,
          coordinateSource: specialPlace.coordinateSource,
          coordinateSourceLabel: specialPlace.coordinateSourceLabel,
        }
      : place;
  });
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
