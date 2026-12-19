import { regions } from './regions.js';

const categories = [
	{ slug: 'wisata', name: 'Wisata' },
	{ slug: 'budaya', name: 'Budaya' },
	{ slug: 'kuliner', name: 'Kuliner' },
	{ slug: 'masjid', name: 'Masjid' }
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
	},
	{
		id: regions.length + 3,
		regionSlug: 'padang',
		slug: 'masjid-raya-sumatera-barat',
		name: 'Masjid Raya Sumatera Barat',
		categorySlug: 'masjid',
		categoryName: 'Masjid',
		summary:
			'Masjid Raya Sumatera Barat merupakan salah satu landmark arsitektur dan keagamaan di Kota Padang.',
		description:
			'Masjid Raya Sumatera Barat merupakan salah satu landmark arsitektur dan keagamaan di Kota Padang.',
		latitude: -0.9243048,
		longitude: 100.3625392,
		coordinateSource: 'https://www.openstreetmap.org/way/186897719'
	},
	{
		id: regions.length + 4,
		regionSlug: 'padang',
		slug: 'pantai-air-manis',
		name: 'Pantai Air Manis',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Pantai di kawasan Air Manis, Padang, yang dikenal dengan legenda Malin Kundang.',
		description:
			'Pantai di kawasan Air Manis, Padang, yang dikenal dengan legenda Malin Kundang.',
		latitude: -0.983452,
		longitude: 100.3595404,
		coordinateSource: 'https://www.openstreetmap.org/way/166905156'
	},
	{
		id: regions.length + 5,
		regionSlug: 'padang',
		slug: 'museum-adityawarman',
		name: 'Museum Adityawarman',
		categorySlug: 'budaya',
		categoryName: 'Budaya',
		summary:
			'Museum di Kota Padang yang menyimpan koleksi sejarah dan budaya Sumatera Barat.',
		description:
			'Museum di Kota Padang yang menyimpan koleksi sejarah dan budaya Sumatera Barat.',
		latitude: -0.9550166,
		longitude: 100.3558681,
		coordinateSource: 'https://www.openstreetmap.org/way/1144612201'
	},
	{
		id: regions.length + 6,
		regionSlug: 'padang',
		slug: 'masjid-al-hakim',
		name: 'Masjid Al-Hakim',
		categorySlug: 'masjid',
		categoryName: 'Masjid',
		summary: 'Masjid Al-Hakim berada di kawasan Jalan Samudra, Kota Padang.',
		description: 'Masjid Al-Hakim berada di kawasan Jalan Samudra, Kota Padang.',
		latitude: -0.9605174,
		longitude: 100.353209,
		coordinateSource: 'https://www.openstreetmap.org/way/1145027523'
	},
	{
		id: regions.length + 7,
		regionSlug: 'padang',
		slug: 'masjid-taqwa-muhammadiyah',
		name: 'Masjid Taqwa Muhammadiyah',
		categorySlug: 'masjid',
		categoryName: 'Masjid',
		summary:
			'Masjid Taqwa Muhammadiyah berada di Jalan M. Yamin, Kota Padang.',
		description:
			'Masjid Taqwa Muhammadiyah berada di Jalan M. Yamin, Kota Padang.',
		latitude: -0.9518528,
		longitude: 100.3598155,
		coordinateSource: 'https://www.openstreetmap.org/way/1094450871'
	},
	{
		id: regions.length + 8,
		regionSlug: 'padang',
		slug: 'masjid-muhammadan',
		name: 'Masjid Muhammadan',
		categorySlug: 'masjid',
		categoryName: 'Masjid',
		summary: 'Masjid bersejarah yang berada di kawasan Pasa Gadang, Kota Padang.',
		description:
			'Masjid bersejarah yang berada di kawasan Pasa Gadang, Kota Padang.',
		latitude: -0.9614922,
		longitude: 100.3641455,
		coordinateSource: 'https://www.openstreetmap.org/way/156351685'
	},
	{
		id: regions.length + 9,
		regionSlug: 'padang',
		slug: 'jembatan-siti-nurbaya',
		name: 'Jembatan Siti Nurbaya',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Jembatan di kawasan Batang Arau yang menjadi salah satu landmark Kota Padang.',
		description:
			'Jembatan di kawasan Batang Arau yang menjadi salah satu landmark Kota Padang.',
		latitude: -0.9651829,
		longitude: 100.3589399,
		coordinateSource: 'https://www.openstreetmap.org/way/1145026003'
	},
	{
		id: regions.length + 10,
		regionSlug: 'lima-puluh-kota',
		slug: 'cagar-alam-lembah-harau',
		name: 'Cagar Alam Lembah Harau',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Kawasan alam Lembah Harau yang berada di Kabupaten Lima Puluh Kota.',
		description:
			'Kawasan alam Lembah Harau yang berada di Kabupaten Lima Puluh Kota.',
		latitude: -0.1006493,
		longitude: 100.6637256,
		coordinateSource: 'https://www.openstreetmap.org/way/1124694174'
	},
	{
		id: regions.length + 11,
		regionSlug: 'lima-puluh-kota',
		slug: 'taman-wisata-alam-lembah-harau',
		name: 'Taman Wisata Alam Lembah Harau',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Kawasan wisata alam di Lembah Harau, Kabupaten Lima Puluh Kota.',
		description:
			'Kawasan wisata alam di Lembah Harau, Kabupaten Lima Puluh Kota.',
		latitude: -0.0717667,
		longitude: 100.700954,
		coordinateSource: 'https://www.openstreetmap.org/way/1066421396'
	},
	{
		id: regions.length + 12,
		regionSlug: 'lima-puluh-kota',
		slug: 'kelok-9',
		name: 'Kelok 9',
		categorySlug: 'wisata',
		categoryName: 'Wisata',
		summary:
			'Jalur berkelok dan kawasan pandang Kelok 9 di Kabupaten Lima Puluh Kota.',
		description:
			'Jalur berkelok dan kawasan pandang Kelok 9 di Kabupaten Lima Puluh Kota.',
		latitude: -0.0681393,
		longitude: 100.6978493,
		coordinateSource: 'https://www.openstreetmap.org/node/595359842'
	},
	{
		id: regions.length + 13,
		regionSlug: 'lima-puluh-kota',
		slug: 'surau-taram',
		name: 'Surau Taram',
		categorySlug: 'masjid',
		categoryName: 'Surau',
		summary:
			'Surau bersejarah di Jorong Cubadak, Nagari Taram, Kecamatan Harau.',
		description:
			'Surau bersejarah di Jorong Cubadak, Nagari Taram, Kecamatan Harau.',
		latitude: -0.210791,
		longitude: 100.696955,
		coordinateSource: 'https://id.wikipedia.org/wiki/Surau_Taram',
		coordinateSourceLabel: 'Wikipedia'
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
