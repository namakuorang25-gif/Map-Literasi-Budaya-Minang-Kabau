import { AppError } from "../errors.js";

/**
 * Validator request sederhana tanpa dependensi tambahan.
 * TODO: Install `zod` lalu ganti validasi manual ini dengan schema zod.
 */
export function requireString(value, fieldName) {
  if (typeof value !== "string" || !value.trim()) {
    throw new AppError(
      `Field "${fieldName}" wajib berupa teks yang tidak kosong.`,
      400,
      "BAD_REQUEST",
    );
  }
  return value.trim();
}

export function optionalString(value) {
  return typeof value === "string" && value.trim() ? value.trim() : null;
}

export function validateSummaryBody(body) {
  return {
    regionSlug: requireString(body?.regionSlug, "regionSlug"),
    mode: optionalString(body?.mode) ?? "umum",
  };
}

export function validateChatBody(body) {
  return {
    question: requireString(body?.question, "question"),
    regionSlug: optionalString(body?.regionSlug),
  };
}

export function validateRouteBody(body) {
  return {
    durationDays: Number(body?.durationDays) || 1,
    interests: Array.isArray(body?.interests) ? body.interests : [],
    startRegion: optionalString(body?.startRegion),
  };
}

export function validateQuizBody(body) {
  return {
    regionSlug: requireString(body?.regionSlug, "regionSlug"),
  };
}

export function validateQuizAnswerBody(body) {
  const sessionId = requireString(body?.sessionId, "sessionId");

  if (!Array.isArray(body?.answers) || body.answers.length === 0) {
    throw new AppError(
      "Answers wajib berupa array yang tidak kosong.",
      400,
      "BAD_REQUEST",
    );
  }

  const answers = body.answers.map((answer, index) => {
    if (!answer || typeof answer !== "object" || Array.isArray(answer)) {
      throw new AppError(
        `Jawaban nomor ${index + 1} tidak valid.`,
        400,
        "BAD_REQUEST",
      );
    }

    if (!Number.isInteger(answer.questionId) || answer.questionId < 1) {
      throw new AppError(
        `Question ID nomor ${index + 1} tidak valid.`,
        400,
        "BAD_REQUEST",
      );
    }

    if (
      !Number.isInteger(answer.selectedAnswer) ||
      answer.selectedAnswer < 0 ||
      answer.selectedAnswer > 3
    ) {
      throw new AppError(
        `Pilihan jawaban nomor ${index + 1} tidak valid.`,
        400,
        "BAD_REQUEST",
      );
    }

    return {
      questionId: answer.questionId,
      selectedAnswer: answer.selectedAnswer,
    };
  });

  const questionIds = answers.map((answer) => answer.questionId);

  if (new Set(questionIds).size !== questionIds.length) {
    throw new AppError(
      "Terdapat jawaban dengan questionId duplikat.",
      400,
      "BAD_REQUEST",
    );
  }

  return { sessionId, answers };
}
