const regionData = [
	['agam', 'Kabupaten Agam', 'Lubuk Basung'],
	['dharmasraya', 'Kabupaten Dharmasraya', 'Pulau Punjung'],
	['kepulauan-mentawai', 'Kabupaten Kepulauan Mentawai', 'Tuapejat'],
	['lima-puluh-kota', 'Kabupaten Lima Puluh Kota', 'Sarilamak'],
	['padang-pariaman', 'Kabupaten Padang Pariaman', 'Parit Malintang'],
	['pasaman', 'Kabupaten Pasaman', 'Lubuk Sikaping'],
	['pasaman-barat', 'Kabupaten Pasaman Barat', 'Simpang Empat'],
	['pesisir-selatan', 'Kabupaten Pesisir Selatan', 'Painan'],
	['sijunjung', 'Kabupaten Sijunjung', 'Muaro Sijunjung'],
	['solok', 'Kabupaten Solok', 'Arosuka'],
	['solok-selatan', 'Kabupaten Solok Selatan', 'Padang Aro'],
	['tanah-datar', 'Kabupaten Tanah Datar', 'Batusangkar'],
	['padang', 'Kota Padang', 'Padang'],
	['bukittinggi', 'Kota Bukittinggi', 'Bukittinggi'],
	['padang-panjang', 'Kota Padang Panjang', 'Padang Panjang'],
	['pariaman', 'Kota Pariaman', 'Pariaman'],
	['payakumbuh', 'Kota Payakumbuh', 'Payakumbuh'],
	['sawahlunto', 'Kota Sawahlunto', 'Sawahlunto'],
	['kota-solok', 'Kota Solok', 'Solok']
];

export const regions = regionData.map(([slug, name, capital], index) => ({
	id: index + 1,
	slug,
	name,
	capital,
	description: `${name} merupakan bagian dari kawasan budaya dan pariwisata Sumatera Barat.`
}));

export const regionsRepo = {
	async findAll() {
		return regions.map((region) => ({ ...region }));
	},
	async findBySlug(slug) {
		const region = regions.find((item) => item.slug === slug);
		return region ? { ...region } : null;
	}
};
