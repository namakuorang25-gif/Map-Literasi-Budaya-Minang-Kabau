import { aiClient } from "../client.js";
import {
  hasSufficientContext,
  filterValidCitations,
  UNKNOWN_FALLBACK,
} from "../guards.js";
import { getAIMode } from "../modes.js";
import { buildRingkasanPrompt } from "../prompts/ringkasan.js";
import { formatCitations } from "../rag/citations.js";
import { retrieveChunks } from "../rag/retriever.js";

export async function runSummarizePipeline({ regionName, regionSlug, mode }) {
  if (typeof regionName !== "string" || !regionName.trim()) {
    throw new TypeError("Nama daerah tidak boleh kosong.");
  }

  const selectedMode = getAIMode(mode);

  const chunks = await retrieveChunks(regionName.trim(), {
    regionSlug,
  });

  if (!hasSufficientContext(chunks)) {
    return {
      summary: UNKNOWN_FALLBACK,
      sources: [],
      mode: selectedMode.id,
    };
  }

  const validChunks = chunks.filter(
    (chunk) =>
      chunk && typeof chunk.content === "string" && chunk.content.trim(),
  );

  if (!hasSufficientContext(validChunks)) {
    return {
      summary: UNKNOWN_FALLBACK,
      sources: [],
      mode: selectedMode.id,
    };
  }

  const context = validChunks.map((chunk) => chunk.content).join("\n---\n");

  const prompt = buildRingkasanPrompt({
    regionName: regionName.trim(),
    mode: selectedMode.id,
    context,
  });

  const response = await aiClient.generate(prompt);
  const summary = response.text.trim();

  const citations = filterValidCitations(
    formatCitations(validChunks),
    validChunks,
  );

  return {
    summary: summary || UNKNOWN_FALLBACK,
    sources: citations,
    mode: selectedMode.id,
  };
}
