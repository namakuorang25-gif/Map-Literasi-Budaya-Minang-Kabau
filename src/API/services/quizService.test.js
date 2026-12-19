import { beforeEach, describe, expect, it, vi } from "vitest";

const mocks = vi.hoisted(() => ({
  runMakeQuizPipeline: vi.fn(),
  quizRepo: {
    createSession: vi.fn(),
    findSession: vi.fn(),
  },
  regionsRepo: {
    findBySlug: vi.fn(),
  },
  stampsRepo: {
    award: vi.fn(),
  },
}));

vi.mock("../../AI/pipelines/makeQuiz.js", () => ({
  runMakeQuizPipeline: mocks.runMakeQuizPipeline,
}));
vi.mock("../../configurate/app.js", () => ({
  appConfig: { quiz: { passScore: 80 } },
}));
vi.mock("../../database/repositories/quiz.js", () => ({
  quizRepo: mocks.quizRepo,
}));
vi.mock("../../database/repositories/regions.js", () => ({
  regionsRepo: mocks.regionsRepo,
}));
vi.mock("../../database/repositories/stamps.js", () => ({
  stampsRepo: mocks.stampsRepo,
}));

const { quizService } = await import("./quizService.js");

const questions = [
  {
    id: "q1",
    prompt: "Pertanyaan satu?",
    options: ["A. Benar", "B. Salah"],
    correctAnswer: "A",
  },
  {
    id: "q2",
    prompt: "Pertanyaan dua?",
    options: ["A. Salah", "B. Benar"],
    correctAnswer: "B",
  },
];

beforeEach(() => {
  vi.clearAllMocks();
  mocks.regionsRepo.findBySlug.mockResolvedValue({
    id: 1,
    name: "Kabupaten Agam",
  });
  mocks.quizRepo.createSession.mockImplementation(async (session) => ({
    ...session,
    regionId: 1,
  }));
  mocks.quizRepo.findSession.mockResolvedValue({
    id: "session-1",
    visitorId: "visitor-1",
    regionId: 1,
    questions,
  });
  mocks.stampsRepo.award.mockResolvedValue({ awarded: true });
});

describe("quizService", () => {
  it("does not expose answer keys when creating a quiz", async () => {
    mocks.runMakeQuizPipeline.mockResolvedValue({ questions });

    const quiz = await quizService.createQuiz("visitor-1", {
      regionSlug: "agam",
    });

    expect(quiz.questions).toEqual([
      {
        id: "q1",
        prompt: "Pertanyaan satu?",
        options: ["A. Benar", "B. Salah"],
      },
      {
        id: "q2",
        prompt: "Pertanyaan dua?",
        options: ["A. Salah", "B. Benar"],
      },
    ]);
    expect(JSON.stringify(quiz)).not.toContain("correctAnswer");
  });

  it("reports incremental correct-answer progress without awarding an incomplete quiz", async () => {
    const result = await quizService.submitAnswers("visitor-1", {
      sessionId: "session-1",
      answers: [{ questionId: "q1", answer: "A" }],
    });

    expect(result).toMatchObject({
      progress: 50,
      correctCount: 1,
      totalCount: 2,
      answeredCount: 1,
      complete: false,
      latestCorrect: true,
      passed: false,
    });
    expect(mocks.stampsRepo.award).not.toHaveBeenCalled();
  });

  it("awards a stamp after all questions are answered and the passing score is reached", async () => {
    const result = await quizService.submitAnswers("visitor-1", {
      sessionId: "session-1",
      answers: [
        { questionId: "q1", answer: "A" },
        { questionId: "q2", answer: "B" },
      ],
    });

    expect(result).toMatchObject({
      progress: 100,
      correctCount: 2,
      totalCount: 2,
      answeredCount: 2,
      complete: true,
      latestCorrect: true,
      passed: true,
    });
    expect(mocks.stampsRepo.award).toHaveBeenCalledWith("visitor-1", 1, 100);
  });

  it("does not allow another visitor to submit answers for the session", async () => {
    await expect(
      quizService.submitAnswers("visitor-2", {
        sessionId: "session-1",
        answers: [{ questionId: "q1", answer: "A" }],
      }),
    ).rejects.toMatchObject({ status: 404, code: "NOT_FOUND" });
  });
});
