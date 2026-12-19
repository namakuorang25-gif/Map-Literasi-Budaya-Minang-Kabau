import { beforeEach, describe, expect, it, vi } from "vitest";

const mocks = vi.hoisted(() => ({
  generate: vi.fn(),
  retrieveChunks: vi.fn(),
}));

vi.mock("../client.js", () => ({
  aiClient: { generate: mocks.generate },
}));
vi.mock("../../configurate/app.js", () => ({
  appConfig: { quiz: { questionCount: 2 } },
}));
vi.mock("../rag/retriever.js", () => ({
  retrieveChunks: mocks.retrieveChunks,
}));

const { runMakeQuizPipeline } = await import("./makeQuiz.js");

const questions = {
  questions: [
    {
      prompt: "Soal satu?",
      options: [
        "A. Pilihan satu",
        "B. Pilihan dua",
        "C. Pilihan tiga",
        "D. Pilihan empat",
      ],
      correctAnswer: "A",
      explanation: "Penjelasan satu.",
    },
    {
      prompt: "Soal dua?",
      options: [
        "A. Pilihan satu",
        "B. Pilihan dua",
        "C. Pilihan tiga",
        "D. Pilihan empat",
      ],
      correctAnswer: "C",
      explanation: "Penjelasan dua.",
    },
  ],
};

beforeEach(() => {
  vi.clearAllMocks();
  mocks.retrieveChunks.mockResolvedValue([
    { content: "Konteks budaya daerah." },
  ]);
  mocks.generate.mockResolvedValue({ text: JSON.stringify(questions) });
});

describe("runMakeQuizPipeline", () => {
  it("uses generated questions and assigns stable question IDs", async () => {
    const result = await runMakeQuizPipeline({
      regionName: "Kabupaten Agam",
      regionSlug: "agam",
    });

    expect(result.questions).toHaveLength(2);
    expect(result.questions[0]).toMatchObject({
      id: "agam-1",
      prompt: "Soal satu?",
      correctAnswer: "A",
    });
    expect(result.questions[1].correctAnswer).toBe("C");
  });

  it("rejects generated questions with invalid answer options", async () => {
    mocks.generate.mockResolvedValue({
      text: JSON.stringify({
        questions: [
          { ...questions.questions[0], options: ["A. Satu", "B. Dua"] },
          questions.questions[1],
        ],
      }),
    });

    await expect(
      runMakeQuizPipeline({ regionName: "Kabupaten Agam", regionSlug: "agam" }),
    ).rejects.toThrow("AI mengembalikan format soal ke-1 yang tidak lengkap.");
  });

  it("rejects invalid JSON instead of substituting placeholder questions", async () => {
    mocks.generate.mockResolvedValue({ text: "bukan JSON" });

    await expect(
      runMakeQuizPipeline({ regionName: "Kabupaten Agam", regionSlug: "agam" }),
    ).rejects.toThrow("AI mengembalikan format kuis yang tidak valid.");
  });
});
