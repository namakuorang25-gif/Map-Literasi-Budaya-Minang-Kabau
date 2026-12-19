import { pool } from "../../configurate/database.js";
import { store } from "./store.js";

export const quizRepo = {
  async findQuestionsByRegion(regionId, questionCount = 5) {
    const [questions] = await pool.execute(
      `SELECT
         id,
         nomor,
         pertanyaan,
         jawaban_benar,
         pembahasan
       FROM soal
       WHERE kota_id = ?
       ORDER BY nomor ASC
       LIMIT ?`,
      [regionId, questionCount],
    );

    if (questions.length === 0) {
      return [];
    }

    const questionIds = questions.map((question) => question.id);
    const placeholders = questionIds.map(() => "?").join(", ");

    const [options] = await pool.execute(
      `SELECT soal_id, huruf, teks
       FROM opsi_jawaban
       WHERE soal_id IN (${placeholders})
       ORDER BY huruf ASC`,
      questionIds,
    );

    const optionsByQuestion = new Map();

    for (const option of options) {
      if (!optionsByQuestion.has(option.soal_id)) {
        optionsByQuestion.set(option.soal_id, []);
      }

      optionsByQuestion
        .get(option.soal_id)
        .push(`${option.huruf}. ${option.teks}`);
    }

    return questions
      .map((question) => ({
        id: String(question.id),
        prompt: question.pertanyaan,
        options: optionsByQuestion.get(question.id) ?? [],
        correctAnswer: question.jawaban_benar,
        explanation: question.pembahasan,
      }))
      .filter((question) => question.options.length === 4);
  },

  async createSession(session) {
    const value = {
      ...session,
      questions: session.questions.map((question) => ({
        ...question,
        options: [...question.options],
      })),
    };

    store.quizSessions.set(session.id, value);

    return { ...value };
  },

  async findSession(sessionId) {
    const session = store.quizSessions.get(sessionId);

    if (!session) return null;

    return {
      ...session,
      questions: session.questions.map((question) => ({
        ...question,
        options: [...question.options],
      })),
    };
  },
};
