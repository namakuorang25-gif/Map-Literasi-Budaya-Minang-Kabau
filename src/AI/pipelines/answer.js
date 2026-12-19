import { aiClient } from "../client.js";
import {
  hasSufficientContext,
  filterValidCitations,
} from "../guards.js";
import { buildTanyaPrompt } from "../prompts/tanya.js";
import { formatCitations } from "../rag/citations.js";
import { retrieveChunks } from "../rag/retriever.js";

const EMPTY_RESPONSE =
  "Maaf, AI belum berhasil menghasilkan jawaban. Silakan coba kembali.";

export async function* runAnswerPipeline({ question, regionSlug }) {
  if (typeof question !== "string" || !question.trim()) {
    throw new TypeError("Pertanyaan tidak boleh kosong.");
  }

  // 1. Ambil referensi dari korpus.
  const chunks = await retrieveChunks(question.trim(), { regionSlug });

  const validChunks = chunks.filter(
    (chunk) =>
      chunk &&
      typeof chunk.content === "string" &&
      chunk.content.trim(),
  );

  // 2. Periksa apakah referensi cukup relevan.
  const hasContext = hasSufficientContext(validChunks);

  // 3. Jika tidak ada referensi yang cukup, Gemini tetap dipanggil.
  const context = hasContext
    ? validChunks.map((chunk) => chunk.content).join("\n---\n")
    : "";

  const prompt = buildTanyaPrompt({
    question: question.trim(),
    context,
    hasCorpusContext: hasContext,
  });

  // 4. Minta Gemini menghasilkan jawaban secara streaming.
  let hasResponse = false;

  for await (const token of aiClient.stream(prompt)) {
    if (typeof token === "string" && token.length > 0) {
      hasResponse = true;
      yield { type: "token", data: token };
    }
  }

  // 5. Tangani jika Gemini tidak menghasilkan teks.
  if (!hasResponse) {
    yield { type: "token", data: EMPTY_RESPONSE };
  }

  // 6. Tampilkan sumber hanya jika referensi korpus cukup.
  const citations = hasContext
    ? filterValidCitations(
        formatCitations(validChunks),
        validChunks,
      )
    : [];

  yield { type: "sources", data: citations };
}