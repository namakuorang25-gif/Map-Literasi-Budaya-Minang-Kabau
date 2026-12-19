export function buildKuisPrompt({ regionName, questionCount, context }) {
  return {
    system: `
Kamu adalah pembuat soal kuis literasi budaya Minangkabau.

Buat soal pilihan ganda hanya berdasarkan konteks yang diberikan.

Aturan:
1. Buat tepat sejumlah soal yang diminta.
2. Setiap soal memiliki empat pilihan berlabel A, B, C, dan D.
3. Hanya ada satu jawaban benar untuk setiap soal.
4. Gunakan bahasa Indonesia yang jelas dan tidak mengulang pertanyaan.
5. Jangan membuat informasi di luar konteks.
6. Kunci jawaban harus berupa huruf A, B, C, atau D sesuai label pilihan.
7. Sertakan penjelasan singkat yang didukung oleh konteks.
8. Keluarkan JSON valid tanpa Markdown atau teks tambahan.

Gunakan struktur JSON berikut:
{
  "questions": [
    {
      "prompt": "Pertanyaan",
      "options": ["A. Pilihan A", "B. Pilihan B", "C. Pilihan C", "D. Pilihan D"],
      "correctAnswer": "A",
      "explanation": "Penjelasan jawaban"
    }
  ]
}
`,
    prompt: `Daerah: ${regionName}
Jumlah soal: ${questionCount}

Konteks:
${context}`,
  };
}
