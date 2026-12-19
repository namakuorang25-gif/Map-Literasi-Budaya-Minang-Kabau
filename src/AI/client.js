import { aiConfig } from '../configurate/ai.js';

/**
 * Satu-satunya pintu ke LLM (server-only).
 * TODO: Hubungkan ke SDK provider yang dipilih (OpenAI / Gemini / Ollama).
 */
export const aiClient = {
	config: aiConfig,
	async generate({ system, prompt }) {
		return {
			text: `[AI stub: ${aiConfig.provider}/${aiConfig.model}] Belum dihubungkan ke API LLM.`,
			meta: { systemLength: system?.length ?? 0, promptLength: prompt?.length ?? 0 }
		};
	},
	async *stream({ system, prompt }) {
		const res = await this.generate({ system, prompt });
		yield res.text;
	}
};
