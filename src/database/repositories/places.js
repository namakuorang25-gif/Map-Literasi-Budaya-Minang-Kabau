import { regions } from './regions.js';

const categories = [
	{ slug: 'wisata', name: 'Wisata' },
	{ slug: 'budaya', name: 'Budaya' },
	{ slug: 'kuliner', name: 'Kuliner' }
];

const places = regions.map((region, index) => ({
	id: index + 1,
	regionSlug: region.slug,
	slug: `objek-utama-${region.slug}`,
	name: `Objek Utama ${region.name}`,
	categorySlug: index % 3 === 0 ? 'wisata' : index % 3 === 1 ? 'budaya' : 'kuliner',
	categoryName: index % 3 === 0 ? 'Wisata' : index % 3 === 1 ? 'Budaya' : 'Kuliner',
	description: `Tempat budaya dan wisata yang mewakili ${region.name}.`
}));

export const placesRepo = {
	async findByRegionSlug(regionSlug, categorySlug = null) {
		return places
			.filter((place) => place.regionSlug === regionSlug)
			.filter((place) => !categorySlug || place.categorySlug === categorySlug)
			.map((place) => ({ ...place }));
	},
	async findBySlug(regionSlug, placeSlug) {
		const place = places.find((item) => item.regionSlug === regionSlug && item.slug === placeSlug);
		return place ? { ...place } : null;
	},
	async search(query) {
		const normalized = query.trim().toLowerCase();
		if (!normalized) return [];
		return places
			.filter((place) =>
				`${place.name} ${place.description}`.toLowerCase().includes(normalized)
			)
			.map((place) => ({ ...place }));
	},
	async findCategories() {
		return categories.map((category) => ({ ...category }));
	}
};
