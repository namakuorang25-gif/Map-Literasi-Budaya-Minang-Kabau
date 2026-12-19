import { runMakeQuizPipeline } from "../../AI/pipelines/makeQuiz.js";
import { appConfig } from "../../configurate/app.js";
import { quizRepo } from "../../database/repositories/quiz.js";
import { regionsRepo } from "../../database/repositories/regions.js";
import { stampsRepo } from "../../database/repositories/stamps.js";
import { AppError } from "../errors.js";

export const quizService = {
  async createQuiz(visitorId, { regionSlug }) {
    const region = await regionsRepo.findBySlug(regionSlug);
    if (!region)
      throw new AppError("Daerah tidak ditemukan.", 404, "NOT_FOUND");

    const quiz = await runMakeQuizPipeline({
      regionName: region.name,
      regionSlug,
    });
    const session = await quizRepo.createSession({
      id: crypto.randomUUID(),
      visitorId,
      regionSlug,
      questions: quiz.questions,
    });
    return {
      sessionId: session.id,
      regionSlug,
      questionCount: quiz.questions.length,
      questions: quiz.questions.map(({ id, prompt, options }) => ({
        id,
        prompt,
        options,
      })),
    };
  },
  async submitAnswers(visitorId, { sessionId, answers }) {
    const session = await quizRepo.findSession(sessionId);
    if (!session)
      throw new AppError("Sesi kuis tidak ditemukan.", 404, "NOT_FOUND");
    if (session.visitorId !== visitorId) {
      throw new AppError("Sesi kuis tidak ditemukan.", 404, "NOT_FOUND");
    }

    const answerByQuestionId = new Map(
      answers.map(({ questionId, answer }) => [questionId, answer]),
    );
    const totalCount = session.questions.length;
    const correct = session.questions.reduce((count, question) => {
      const expected = question.correctAnswer ?? question.answer;
      return count + (answerByQuestionId.get(question.id) === expected ? 1 : 0);
    }, 0);
    const answeredCount = session.questions.filter((question) =>
      answerByQuestionId.has(question.id),
    ).length;
    const score =
      totalCount === 0 ? 0 : Math.round((correct / totalCount) * 100);
    const complete = totalCount > 0 && answeredCount === totalCount;
    const passed = complete && score >= appConfig.quiz.passScore;
    const latestAnswer = answers.at(-1);
    const latestQuestion = session.questions.find(
      (question) => question.id === latestAnswer?.questionId,
    );
    const latestCorrect = latestQuestion
      ? answerByQuestionId.get(latestQuestion.id) ===
        (latestQuestion.correctAnswer ?? latestQuestion.answer)
      : false;
    const stamp =
      passed && session?.regionId
        ? await stampsRepo.award(visitorId, session.regionId, score)
        : { awarded: false };
    return {
      score,
      progress: score,
      correctCount: correct,
      totalCount,
      answeredCount,
      complete,
      latestCorrect,
      latestExplanation: latestQuestion?.explanation ?? null,
      passed,
      receivedCount: answers.length,
      stamp,
    };
  },
};
