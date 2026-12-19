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
  if (!Array.isArray(body?.answers)) {
    throw new AppError(
      'Field "answers" wajib berupa daftar jawaban.',
      400,
      "BAD_REQUEST",
    );
  }

  return {
    sessionId: requireString(body?.sessionId, "sessionId"),
    answers: body.answers.map((item, index) => ({
      questionId: requireString(
        item?.questionId,
        `answers[${index}].questionId`,
      ),
      answer: requireString(item?.answer, `answers[${index}].answer`),
    })),
  };
}
