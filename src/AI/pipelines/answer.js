import { aiClient } from "../client.js";
import {
  hasSufficientContext,
  filterValidCitations,
  UNKNOWN_FALLBACK,
} from "../guards.js";
import { buildTanyaPrompt } from "../prompts/tanya.js";
import { formatCitations } from "../rag/citations.js";
import { retrieveChunks } from "../rag/retriever.js";

export async function* runAnswerPipeline({ question, regionSlug }) {
  if (typeof question !== "string" || !question.trim()) {
    throw new TypeError("Pertanyaan tidak boleh kosong.");
  }

  const chunks = await retrieveChunks(question.trim(), { regionSlug });

  if (!hasSufficientContext(chunks)) {
    yield { type: "token", data: UNKNOWN_FALLBACK };
    yield { type: "sources", data: [] };
    return;
  }

  const validChunks = chunks.filter(
    (chunk) =>
      chunk && typeof chunk.content === "string" && chunk.content.trim(),
  );

  if (!hasSufficientContext(validChunks)) {
    yield { type: "token", data: UNKNOWN_FALLBACK };
    yield { type: "sources", data: [] };
    return;
  }

  const context = validChunks.map((chunk) => chunk.content).join("\n---\n");

  const prompt = buildTanyaPrompt({
    question: question.trim(),
    context,
  });

  let hasResponse = false;

  for await (const token of aiClient.stream(prompt)) {
    if (typeof token === "string" && token.length > 0) {
      hasResponse = true;
      yield { type: "token", data: token };
    }
  }

  if (!hasResponse) {
    yield { type: "token", data: UNKNOWN_FALLBACK };
  }

  const citations = filterValidCitations(
    formatCitations(validChunks),
    validChunks,
  );

  yield { type: "sources", data: citations };
}
