import { appConfig } from "../../configurate/app.js";
import { aiClient } from "../client.js";
import { hasSufficientContext, UNKNOWN_FALLBACK } from "../guards.js";
import { buildKuisPrompt } from "../prompts/kuis.js";
import { retrieveChunks } from "../rag/retriever.js";

const optionLabels = ["A", "B", "C", "D"];

function parseQuizResponse(text, regionSlug, questionCount) {
  if (typeof text !== "string" || !text.trim()) {
    throw new Error("Respons AI untuk kuis kosong.");
  }

  const jsonText = text
    .trim()
    .replace(/^```(?:json)?\s*/i, "")
    .replace(/\s*```$/, "")
    .trim();

  let parsed;

  try {
    parsed = JSON.parse(jsonText);
  } catch {
    throw new Error("AI mengembalikan format kuis yang tidak valid.");
  }

  if (
    !Array.isArray(parsed?.questions) ||
    parsed.questions.length !== questionCount
  ) {
    throw new Error(`AI harus mengembalikan tepat ${questionCount} soal.`);
  }

  return parsed.questions.map((question, index) => {
    const options = Array.isArray(question?.options)
      ? question.options.map((option) =>
          typeof option === "string" ? option.trim() : "",
        )
      : [];

    const labels = options.map(
      (option) => option.match(/^\s*([A-D])(?:[.)])/)?.[1],
    );

    const correctAnswer =
      typeof question?.correctAnswer === "string"
        ? question.correctAnswer.trim().toUpperCase()
        : "";

    if (
      typeof question?.prompt !== "string" ||
      !question.prompt.trim() ||
      options.length !== 4 ||
      options.some((option) => !option) ||
      new Set(labels).size !== 4 ||
      optionLabels.some((label) => !labels.includes(label)) ||
      !optionLabels.includes(correctAnswer) ||
      typeof question.explanation !== "string" ||
      !question.explanation.trim()
    ) {
      throw new Error(
        `AI mengembalikan format soal ke-${index + 1} yang tidak lengkap.`,
      );
    }

    return {
      id: `${regionSlug}-${index + 1}`,
      prompt: question.prompt.trim(),
      options,
      correctAnswer,
      explanation: question.explanation.trim(),
    };
  });
}

export async function runMakeQuizPipeline({ regionName, regionSlug }) {
  if (typeof regionName !== "string" || !regionName.trim()) {
    throw new TypeError("Nama daerah tidak boleh kosong.");
  }

  if (typeof regionSlug !== "string" || !regionSlug.trim()) {
    throw new TypeError("Slug daerah tidak boleh kosong.");
  }

  const normalizedSlug = regionSlug.trim();
  const questionCount = appConfig.quiz.questionCount;

  if (!Number.isInteger(questionCount) || questionCount < 1) {
    throw new Error("Konfigurasi jumlah soal kuis tidak valid.");
  }

  const chunks = await retrieveChunks(regionName.trim(), {
    regionSlug: normalizedSlug,
  });

  const validChunks = chunks.filter(
    (chunk) =>
      chunk &&
      chunk.id != null &&
      typeof chunk.content === "string" &&
      chunk.content.trim().length > 0,
  );

  if (!hasSufficientContext(validChunks)) {
    return {
      regionSlug: normalizedSlug,
      questionCount,
      questions: [],
      message: UNKNOWN_FALLBACK,
    };
  }

  const context = validChunks
    .map((chunk) => chunk.content.trim())
    .join("\n---\n");

  const prompt = buildKuisPrompt({
    regionName: regionName.trim(),
    questionCount,
    context,
  });

  const response = await aiClient.generate(prompt);
  const questions = parseQuizResponse(
    response.text,
    normalizedSlug,
    questionCount,
  );

  return {
    regionSlug: normalizedSlug,
    questionCount,
    questions,
    message: null,
  };
}
