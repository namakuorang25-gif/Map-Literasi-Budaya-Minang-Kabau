import { aiConfig } from "../configurate/ai.js";

export const UNKNOWN_FALLBACK =
  "Maaf, saya belum menemukan sumber terpercaya di korpus untuk menjawab pertanyaan itu.";

/**
 * Memeriksa kecukupan relevansi konteks.
 */
export function hasSufficientContext(
  chunks,
  threshold = aiConfig.corpusThreshold,
) {
  if (!Array.isArray(chunks) || chunks.length === 0) {
    return false;
  }

  if (
    typeof threshold !== "number" ||
    !Number.isFinite(threshold) ||
    threshold < 0 ||
    threshold > 1
  ) {
    return false;
  }

  return chunks.some(
    (chunk) =>
      typeof chunk?.score === "number" &&
      Number.isFinite(chunk.score) &&
      chunk.score >= threshold,
  );
}

/**
 * Memastikan sitasi berasal dari chunk yang ditemukan.
 */
export function filterValidCitations(citations, chunks) {
  if (!Array.isArray(citations) || !Array.isArray(chunks)) {
    return [];
  }

  const allowed = new Set(
    chunks
      .filter((chunk) => chunk?.id != null)
      .map((chunk) => String(chunk.id)),
  );

  return citations.filter(
    (citation) => citation?.id != null && allowed.has(String(citation.id)),
  );
}
