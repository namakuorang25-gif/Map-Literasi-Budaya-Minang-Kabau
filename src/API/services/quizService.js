import { runMakeQuizPipeline } from "../../AI/pipelines/makeQuiz.js";
import { appConfig } from "../../configurate/app.js";
import { quizRepo } from "../../database/repositories/quiz.js";
import { regionsRepo } from "../../database/repositories/regions.js";
import { stampsRepo } from "../../database/repositories/stamps.js";
import { AppError } from "../errors.js";

export const quizService = {
  async createQuiz(visitorId, { regionSlug }) {
    const region = await regionsRepo.findBySlug(regionSlug);

    if (!region) {
      throw new AppError("Daerah tidak ditemukan.", 404, "NOT_FOUND");
    }

    const quiz = await runMakeQuizPipeline({
      regionName: region.name,
      regionSlug,
    });

    if (!quiz.questions || quiz.questions.length === 0) {
      throw new AppError(
        "Belum tersedia sumber yang cukup untuk membuat kuis.",
        422,
        "INSUFFICIENT_CONTEXT",
      );
    }

    const session = await quizRepo.createSession({
      id: crypto.randomUUID(),
      visitorId,
      regionSlug,
      questions: quiz.questions,
    });

    return {
      sessionId: session.id,
      regionSlug: quiz.regionSlug,
      questionCount: quiz.questionCount,
      questions: quiz.publicQuestions,
    };
  },

  async submitAnswers(visitorId, { sessionId, answers }) {
    const session = await quizRepo.findSession(sessionId);

    if (!session || session.visitorId !== visitorId) {
      throw new AppError("Sesi kuis tidak ditemukan.", 404, "NOT_FOUND");
    }

    if (!Array.isArray(session.questions) || session.questions.length === 0) {
      throw new AppError(
        "Data soal pada sesi kuis tidak valid.",
        500,
        "INVALID_QUIZ_SESSION",
      );
    }

    const questionIds = new Set(
      session.questions.map((question) => question.id),
    );

    if (
      answers.length !== session.questions.length ||
      answers.some((answer) => !questionIds.has(answer.questionId))
    ) {
      throw new AppError(
        "Jawaban harus mencakup seluruh soal kuis.",
        400,
        "INCOMPLETE_ANSWERS",
      );
    }

    const answersByQuestionId = new Map(
      answers.map(({ questionId, selectedAnswer }) => [
        questionId,
        selectedAnswer,
      ]),
    );

    const correct = session.questions.reduce(
      (count, question) =>
        count +
        (answersByQuestionId.get(question.id) === question.correctAnswer
          ? 1
          : 0),
      0,
    );

    const score = Math.round((correct / session.questions.length) * 100);

    const passed = score >= appConfig.quiz.passScore;

    const stamp =
      passed && session.regionId
        ? await stampsRepo.award(visitorId, session.regionId, score)
        : { awarded: false };

    return {
      score,
      passed,
      receivedCount: answers.length,
      stamp,
    };
  },
};
