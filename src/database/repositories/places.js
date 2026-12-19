import { regions } from './regions.js';

const categories = [
	{ slug: 'wisata', name: 'Wisata' },
	{ slug: 'budaya', name: 'Budaya' },
	{ slug: 'kuliner', name: 'Kuliner' }
];

const places = [
	...regions.map((region, index) => {
		const description = `Tempat budaya dan wisata yang mewakili ${region.name}.`;
		return {
			id: index + 1,
			regionSlug: region.slug,
			slug: `objek-utama-${region.slug}`,
			name: `Objek Utama ${region.name}`,
			categorySlug:
				index % 3 === 0 ? 'wisata' : index % 3 === 1 ? 'budaya' : 'kuliner',
			categoryName:
				index % 3 === 0 ? 'Wisata' : index % 3 === 1 ? 'Budaya' : 'Kuliner',
			summary: description,
			description
		};
	}),
	{
		id: regions.length + 1,
		regionSlug: 'bukittinggi',
		slug: 'jam-gadang',
		name: 'Jam Gadang',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Menara jam ikonik di pusat Kota Bukittinggi yang selesai dibangun pada 1926.',
		description:
			'Menara jam ikonik di pusat Kota Bukittinggi yang selesai dibangun pada 1926.',
		latitude: -0.3052036,
		longitude: 100.3695462,
		coordinateSource: 'https://www.openstreetmap.org/way/1375076612'
	},
	{
		id: regions.length + 2,
		regionSlug: 'tanah-datar',
		slug: 'istano-basa-pagaruyung',
		name: 'Istano Basa Pagaruyung',
		categorySlug: 'budaya',
		categoryName: 'Budaya',
		summary:
			'Replika istana Kerajaan Pagaruyung dengan arsitektur Rumah Gadang bertingkat.',
		description:
			'Replika istana Kerajaan Pagaruyung dengan arsitektur Rumah Gadang bertingkat.',
		latitude: -0.4713638,
		longitude: 100.6214909,
		coordinateSource: 'https://www.openstreetmap.org/way/1365675212'
	}
];

export const placesRepo = {
	async findByRegionSlug(regionSlug, categorySlug = null) {
		return places
			.filter((place) => place.regionSlug === regionSlug)
			.filter((place) => !categorySlug || place.categorySlug === categorySlug)
			.map((place) => ({ ...place }));
	},
	async findBySlug(regionSlug, placeSlug) {
		const place = places.find(
			(item) => item.regionSlug === regionSlug && item.slug === placeSlug
		);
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
