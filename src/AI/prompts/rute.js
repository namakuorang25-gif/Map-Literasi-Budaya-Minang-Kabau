export function buildRutePrompt({ preferences, context }) {
  return {
    system:
      "Susun rekomendasi rute kunjungan budaya di Sumatera Barat secara terurut berdasarkan preferensi pengguna dan konteks yang tersedia.",
    prompt: `Preferensi: ${JSON.stringify(preferences)}\n\nKonteks:\n${context}`,
  };
}
