export function buildKuisPrompt({ regionName, questionCount, context }) {
  return {
    system:
      'Buat soal pilihan ganda tentang daerah yang diminta hanya dari konteks yang diberikan. Balas hanya JSON valid tanpa markdown dengan bentuk {"questions":[{"prompt":"...","options":["A. ...","B. ...","C. ...","D. ..."],"correctAnswer":"A","explanation":"..."}]}. Setiap soal harus punya empat opsi berlabel A sampai D, satu kunci jawaban berupa huruf A-D, dan penjelasan singkat yang bersumber dari konteks.',
    prompt: `Daerah: ${regionName}\nJumlah soal: ${questionCount}\n\nKonteks:\n${context}`,
  };
}
