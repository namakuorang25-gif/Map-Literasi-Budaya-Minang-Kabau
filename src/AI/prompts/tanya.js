export function buildTanyaPrompt({ question, context }) {
  return {
    system:
      "Kamu adalah asisten literasi budaya Minangkabau. Jika jawaban tidak ada di konteks, katakan belum tahu.",
    prompt: `Pertanyaan: ${question}\n\nKonteks:\n${context}`,
  };
}
