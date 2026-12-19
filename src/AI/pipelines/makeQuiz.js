import { appConfig } from "../../configurate/app.js";
import { aiClient } from "../client.js";
import { hasSufficientContext, UNKNOWN_FALLBACK } from "../guards.js";
import { buildKuisPrompt } from "../prompts/kuis.js";
import { retrieveChunks } from "../rag/retriever.js";

function parseQuizResponse(raw) {
  if (typeof raw !== "string" || !raw.trim()) {
    throw new Error("Respons AI untuk kuis kosong.");
  }

  const cleaned = raw
    .trim()
    .replace(/^```(?:json)?\s*/i, "")
    .replace(/\s*```$/, "");

  let parsed;

  try {
    parsed = JSON.parse(cleaned);
  } catch {
    throw new Error("Respons AI bukan JSON yang valid.");
  }

  if (!parsed || !Array.isArray(parsed.questions)) {
    throw new Error("Format respons AI tidak memiliki daftar questions.");
  }

  return parsed.questions;
}

function validateQuestions(questions, questionCount) {
  if (questions.length !== questionCount) {
    throw new Error(
      `Jumlah soal AI tidak sesuai. Diharapkan ${questionCount} soal.`,
    );
  }

  return questions.map((question, index) => {
    if (
      !question ||
      typeof question.question !== "string" ||
      !question.question.trim()
    ) {
      throw new Error(`Pertanyaan nomor ${index + 1} tidak valid.`);
    }

    if (
      !Array.isArray(question.options) ||
      question.options.length !== 4 ||
      question.options.some(
        (option) => typeof option !== "string" || !option.trim(),
      )
    ) {
      throw new Error(`Pilihan jawaban nomor ${index + 1} tidak valid.`);
    }

    if (
      !Number.isInteger(question.correctAnswer) ||
      question.correctAnswer < 0 ||
      question.correctAnswer > 3
    ) {
      throw new Error(`Kunci jawaban nomor ${index + 1} tidak valid.`);
    }

    if (
      typeof question.explanation !== "string" ||
      !question.explanation.trim()
    ) {
      throw new Error(`Penjelasan nomor ${index + 1} tidak valid.`);
    }

    return {
      id: index + 1,
      question: question.question.trim(),
      options: question.options.map((option) => option.trim()),
      correctAnswer: question.correctAnswer,
      explanation: question.explanation.trim(),
    };
  });
}

export async function runMakeQuizPipeline({ regionName, regionSlug }) {
  if (typeof regionName !== "string" || !regionName.trim()) {
    throw new TypeError("Nama daerah tidak boleh kosong.");
  }

  const questionCount = appConfig.quiz.questionCount;

  if (!Number.isInteger(questionCount) || questionCount < 1) {
    throw new Error("Konfigurasi jumlah soal kuis tidak valid.");
  }

  const chunks = await retrieveChunks(regionName.trim(), {
    regionSlug,
  });

  if (!hasSufficientContext(chunks)) {
    return {
      regionSlug,
      questionCount,
      questions: [],
      publicQuestions: [],
      message: UNKNOWN_FALLBACK,
    };
  }

  const validChunks = chunks.filter(
    (chunk) =>
      chunk && typeof chunk.content === "string" && chunk.content.trim(),
  );

  if (!hasSufficientContext(validChunks)) {
    return {
      regionSlug,
      questionCount,
      questions: [],
      publicQuestions: [],
      message: UNKNOWN_FALLBACK,
    };
  }

  const context = validChunks.map((chunk) => chunk.content).join("\n---\n");

  const prompt = buildKuisPrompt({
    regionName: regionName.trim(),
    questionCount,
    context,
  });

  const response = await aiClient.generate(prompt);
  const rawQuestions = parseQuizResponse(response.text);
  const questions = validateQuestions(rawQuestions, questionCount);

  const publicQuestions = questions.map(({ id, question, options }) => ({
    id,
    question,
    options,
  }));

  return {
    regionSlug,
    questionCount,
    questions,
    publicQuestions,
    message: null,
  };
}
