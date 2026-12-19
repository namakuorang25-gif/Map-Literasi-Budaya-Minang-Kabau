import { AI_MODES, DEFAULT_AI_MODE } from "../modes.js";

export function buildRingkasanPrompt({
  regionName,
  mode = DEFAULT_AI_MODE,
  context,
}) {
  const modeDef = AI_MODES[mode] ?? AI_MODES[DEFAULT_AI_MODE];
  return {
    system: `Kamu adalah pemandu literasi budaya Minangkabau. Jawab HANYA berdasarkan konteks korpus. ${modeDef.instruction}`,
    prompt: `Daerah: ${regionName}\n\nKonteks:\n${context}`,
  };
}
