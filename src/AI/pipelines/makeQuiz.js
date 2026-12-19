import { appConfig } from "../../configurate/app.js";
import { aiClient } from "../client.js";
import { buildKuisPrompt } from "../prompts/kuis.js";
import { retrieveChunks } from "../rag/retriever.js";

const optionLabels = ["A", "B", "C", "D"];

function parseQuizResponse(text, regionSlug, questionCount) {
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
      ? question.options.map((option) => String(option).trim())
      : [];
    const correctAnswer = String(
      question?.correctAnswer ?? question?.answer ?? "",
    )
      .trim()
      .toUpperCase();
    const optionLabelsInQuestion = options.map(
      (option) => option.match(/^\s*([A-D])(?:[.)])/)?.[1],
    );

    if (
      typeof question?.prompt !== "string" ||
      !question.prompt.trim() ||
      options.length !== optionLabels.length ||
      optionLabels.some((label) => !optionLabelsInQuestion.includes(label)) ||
      !optionLabels.includes(correctAnswer)
    ) {
      throw new Error(
        `AI mengembalikan format soal ke-${index + 1} yang tidak lengkap.`,
      );
    }

    return {
      id: `${regionSlug}-${index + 1}`,
      prompt: question.prompt.trim(),
      options,
      answer: correctAnswer,
      correctAnswer,
      explanation:
        typeof question.explanation === "string"
          ? question.explanation.trim()
          : "",
    };
  });
}

export async function runMakeQuizPipeline({ regionName, regionSlug }) {
  const questionCount = Math.max(1, appConfig.quiz.questionCount);
  const chunks = await retrieveChunks(regionName, { regionSlug });
  const context = chunks.map((c) => c.content).join("\n---\n");
  const prompt = buildKuisPrompt({ regionName, questionCount, context });
  const res = await aiClient.generate(prompt);
  const questions = parseQuizResponse(res.text, regionSlug, questionCount);
  return { regionSlug, questionCount, questions };
}
