import { randomUUID } from "node:crypto";
import { appConfig } from "../../configurate/app.js";
import { quizRepo } from "../../database/repositories/quiz.js";
import { regionsRepo } from "../../database/repositories/regions.js";
import { stampsRepo } from "../../database/repositories/stamps.js";
import { AppError } from "../errors.js";

const answerOptions = new Set(["A", "B", "C", "D"]);

export const quizService = {
  async createQuiz(visitorId, { regionSlug }) {
    const region = await regionsRepo.findBySlug(regionSlug);

    if (!region) {
      throw new AppError("Daerah tidak ditemukan.", 404, "NOT_FOUND");
    }

    const questions = await quizRepo.findQuestionsByRegion(
      region.id,
      appConfig.quiz.questionCount
    );

    if (questions.length === 0) {
      throw new AppError(
        "Belum tersedia soal kuis untuk daerah ini.",
        422,
        "QUIZ_NOT_AVAILABLE"
      );
    }

    const session = await quizRepo.createSession({
      id: randomUUID(),
      visitorId,
      regionId: region.id,
      regionSlug: region.slug,
      questions,
    });

    return {
      sessionId: session.id,
      regionSlug: region.slug,
      questionCount: questions.length,
      questions: questions.map(({ id, prompt, options }) => ({
        id,
        prompt,
        options,
      })),
    };
  },

  async submitAnswers(visitorId, { sessionId, answers }) {
    if (!Array.isArray(answers)) {
      throw new AppError(
        "Daftar jawaban harus berupa array.",
        400,
        "BAD_REQUEST"
      );
    }

    const session = await quizRepo.findSession(sessionId);

    if (!session || session.visitorId !== visitorId) {
      throw new AppError(
        "Sesi kuis tidak ditemukan.",
        404,
        "NOT_FOUND"
      );
    }

    if (!Array.isArray(session.questions) || session.questions.length === 0) {
      throw new AppError(
        "Data soal pada sesi kuis tidak valid.",
        500,
        "INVALID_QUIZ_SESSION"
      );
    }

    const questionIds = new Set(
      session.questions.map((question) => question.id)
    );

    const answerIds = answers.map((answer) => answer.questionId);

    if (
      answers.length === 0 ||
      answers.some(
        (answer) =>
          !questionIds.has(answer.questionId) ||
          !answerOptions.has(answer.answer)
      ) ||
      new Set(answerIds).size !== answerIds.length
    ) {
      throw new AppError(
        "Daftar jawaban kuis tidak valid.",
        400,
        "BAD_REQUEST"
      );
    }

    const answersByQuestionId = new Map(
      answers.map(({ questionId, answer }) => [questionId, answer])
    );

    const correct = session.questions.reduce(
      (count, question) =>
        count +
        (answersByQuestionId.get(question.id) === question.correctAnswer
          ? 1
          : 0),
      0
    );

    const totalCount = session.questions.length;

    const answeredCount = session.questions.filter(
      (question) => answersByQuestionId.has(question.id)
    ).length;

    const score = Math.round((correct / totalCount) * 100);
    const complete = answeredCount === totalCount;
    const passed = complete && score >= appConfig.quiz.passScore;

    const latestAnswer = answers.at(-1);
    const latestQuestion = session.questions.find(
      (question) => question.id === latestAnswer.questionId
    );

    const latestCorrect =
      answersByQuestionId.get(latestQuestion.id) ===
      latestQuestion.correctAnswer;

    const stamp =
      passed && session.regionId
        ? await stampsRepo.award(
            visitorId,
            session.regionId,
            score
          )
        : { awarded: false, stamp: null };

    return {
      score,
      progress: score,
      correctCount: correct,
      totalCount,
      answeredCount,
      complete,
      latestCorrect,
      latestExplanation: latestQuestion.explanation,
      passed,
      receivedCount: answers.length,
      stamp,
    };
  },
};
