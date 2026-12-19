import { corpusRepo } from "../../database/repositories/corpus.js";

/**
 * Mengambil potongan korpus yang relevan dengan pertanyaan.
 */
export async function retrieveChunks(query, options = {}) {
  if (typeof query !== "string" || !query.trim()) {
    throw new TypeError("Query pencarian harus berupa teks yang tidak kosong.");
  }

  if (
    options === null ||
    typeof options !== "object" ||
    Array.isArray(options)
  ) {
    throw new TypeError("Options retrieval harus berupa objek.");
  }

  const chunks = await corpusRepo.findRelevant(query.trim(), options);

  if (!Array.isArray(chunks)) {
    throw new TypeError("Hasil retrieval harus berupa array.");
  }

  return chunks.filter(
    (chunk) =>
      chunk &&
      chunk.id != null &&
      typeof chunk.content === "string" &&
      chunk.content.trim().length > 0,
  );
}
