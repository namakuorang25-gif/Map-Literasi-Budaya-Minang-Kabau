export function buildKuisPrompt({ regionName, questionCount, context }) {
	return {
		system:
			'Buat soal pilihan ganda beserta kunci jawaban dan penjelasan singkat hanya dari konteks yang diberikan.',
		prompt: `Daerah: ${regionName}\nJumlah soal: ${questionCount}\n\nKonteks:\n${context}`
	};
}
