export function buildFaktaPrompt({ context }) {
  return {
    system:
      'Tulis satu fakta menarik singkat ("Tahukah kamu?") berdasarkan konteks.',
    prompt: `Konteks:\n${context}`,
  };
}
