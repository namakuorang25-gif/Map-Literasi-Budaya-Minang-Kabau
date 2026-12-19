/**
 * Definisi mode ringkasan AI: "30 detik", "Umum", "Untuk SMP".
 */
export const AI_MODES = {
	'30-detik': {
		id: '30-detik',
		label: '30 detik',
		instruction: 'Ringkas maksimal 3 poin singkat yang bisa dibaca dalam 30 detik.'
	},
	umum: {
		id: 'umum',
		label: 'Umum',
		instruction: 'Jelaskan dengan bahasa Indonesia yang jelas, informatif, dan netral untuk pembaca umum.'
	},
	smp: {
		id: 'smp',
		label: 'Untuk SMP',
		instruction: 'Jelaskan dengan bahasa ramah pelajar SMP, kalimat pendek, dan contoh konkret.'
	}
};

export const DEFAULT_AI_MODE = 'umum';
