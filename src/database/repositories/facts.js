const facts = [
	'Rumah gadang merupakan simbol arsitektur tradisional Minangkabau.',
	'Sistem matrilineal Minangkabau diwariskan melalui garis ibu.',
	'Randang merupakan salah satu kuliner khas Minangkabau.',
	'Pacu jawi adalah tradisi budaya yang dikenal di Sumatera Barat.'
];

export const factsRepo = {
	async getRandom() {
		const content = facts[Math.floor(Math.random() * facts.length)];
		return { id: crypto.randomUUID(), content };
	}
};
