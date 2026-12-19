import { aiClient } from "../client.js";
import { buildRutePrompt } from "../prompts/rute.js";
import { retrieveChunks } from "../rag/retriever.js";

export async function runPlanRoutePipeline({ preferences }) {
  const chunks = await retrieveChunks(JSON.stringify(preferences));
  const context = chunks.map((c) => c.content).join("\n---\n");
  const prompt = buildRutePrompt({ preferences, context });
  const res = await aiClient.generate(prompt);
  return { text: res.text, stops: [] };
}
